#include "HyjalAccountSettings.h"
#include "DB2Stores.h"
#include "Player.h"
#include "ScriptMgr.h"
#include "SharedDefines.h"

namespace
{
class hyjal_account_settings_player : public PlayerScript
{
public:
    hyjal_account_settings_player() : PlayerScript("hyjal_account_settings_player") { }

    static constexpr uint32 SPELL_SPECTRAL_BEAR = 1302661;
    static constexpr uint32 SPELL_APPRENTICE_RIDING = 33388;
    static constexpr uint32 SPELL_JOURNEYMAN_RIDING = 33391;
    static constexpr uint16 RIDING_SKILL = 150;

    void OnLogin(Player* player, bool /*firstLogin*/) override
    {
        HyjalAccountSettings::Load(player);
        HyjalAccountSettings::GrantLoneWolfShirt(player);
        HyjalAccountSettings::GrantLoneWolfTitle(player);

        if (HyjalAccountSettings::LoneWolf(player))
            return;

        for (uint32 spell : { SPELL_APPRENTICE_RIDING, SPELL_JOURNEYMAN_RIDING })
            if (!player->HasSpell(spell))
                player->LearnSpell(spell, false);

        if (HyjalAccountSettings::FreeMount(player))
        {
            if (!player->HasSpell(SPELL_SPECTRAL_BEAR))
                player->LearnSpell(SPELL_SPECTRAL_BEAR, false);
        }
        else if (player->HasSpell(SPELL_SPECTRAL_BEAR))
            player->RemoveSpell(SPELL_SPECTRAL_BEAR);

        if (player->GetSkillValue(SKILL_RIDING) < RIDING_SKILL)
            player->SetSkill(SKILL_RIDING, 2, RIDING_SKILL, RIDING_SKILL);

        TaxiNodeFlags const factionFlag = player->GetTeam() == ALLIANCE
            ? TaxiNodeFlags::ShowOnAllianceMap
            : TaxiNodeFlags::ShowOnHordeMap;

        for (TaxiNodesEntry const* node : sTaxiNodesStore)
        {
            if (node->ContinentID != 0 && node->ContinentID != 1 && node->ContinentID != 2991)
                continue;
            if (!node->IsPartOfTaxiNetwork() || !node->GetFlags().HasFlag(factionFlag) || node->GetFlags().HasFlag(TaxiNodeFlags::EndPointOnly))
                continue;
            if (HyjalAccountSettings::AllFlightPaths(player))
                player->m_taxi.SetTaximaskNode(node->ID);
        }
    }

    void OnLogout(Player* player) override
    {
        HyjalAccountSettings::SaveProgress(player);
        HyjalAccountSettings::Unload(player);
    }
};

class hyjal_account_settings_world : public WorldScript
{
public:
    hyjal_account_settings_world() : WorldScript("hyjal_account_settings_world") { }

    void OnUpdate(uint32 diff) override
    {
        if (diff < _remaining)
        {
            _remaining -= diff;
            return;
        }
        _remaining = 30000;
        HyjalAccountSettings::Heartbeat();
    }

private:
    uint32 _remaining = 1000;
};
}

void AddSC_hyjal_account_settings()
{
    new hyjal_account_settings_player();
    new hyjal_account_settings_world();
}