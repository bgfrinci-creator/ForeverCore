#include "ScriptMgr.h"
#include "Player.h"
#include "HyjalAccountSettings.h"

class hyjal_starter_mount : public PlayerScript
{
public:
    hyjal_starter_mount() : PlayerScript("hyjal_starter_mount") {}

    static constexpr uint32 SPELL_SPECTRAL_BEAR = 1302661;

    void OnLogin(Player* player, bool /*firstLogin*/) override
    {
        if (!player)
            return;

        HyjalAccountSettings::Load(player);

        if (HyjalAccountSettings::FreeMount(player))
        {
            if (!player->HasSpell(SPELL_SPECTRAL_BEAR))
                player->LearnSpell(SPELL_SPECTRAL_BEAR, false);
        }
        else
        {
            player->RemoveAurasDueToSpell(SPELL_SPECTRAL_BEAR);
            if (player->HasSpell(SPELL_SPECTRAL_BEAR))
                player->RemoveSpell(SPELL_SPECTRAL_BEAR);
        }
    }

    void OnLogout(Player* player) override
    {
        if (!player)
            return;

        HyjalAccountSettings::Unload(player);
    }
};

void AddSC_hyjal_starter_mount()
{
    new hyjal_starter_mount();
}
