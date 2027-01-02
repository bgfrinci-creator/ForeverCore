/*
 * This file is part of the TrinityCore Project. See AUTHORS file for Copyright information
 *
 * This program is free software; you can redistribute it and/or modify it
 * under the terms of the GNU General Public License as published by the
 * Free Software Foundation; either version 2 of the License, or (at your
 * option) any later version.
 *
 * This program is distributed in the hope that it will be useful, but WITHOUT
 * ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
 * FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for
 * more details.
 *
 * You should have received a copy of the GNU General Public License along
 * with this program. If not, see <http://www.gnu.org/licenses/>.
 */

#ifndef TRINITY_CLASSIC_HIT_PAYOUT_H
#define TRINITY_CLASSIC_HIT_PAYOUT_H

#include "Creature.h"
#include "DB2Stores.h"

// WoW Forever: what is made of a hit (a copy, a burn or bleed, a shield, a leech's heal) loses the health that the level of the creature hit
// adds above 60: the expected health of a level 60 creature over that of its own level, 0.971 at 61, 0.943 at 62, 0.916 at 63. The hit itself
// loses nothing (wowsims/forever, MIT, docs/evidence EV-0355, raid creatures; Vampiric Embrace is not one of these). Live starts from the
// dungeon's own level in a dungeon, which is not known for each of them, so below level 61 nothing changes here.
inline float GetClassicHitPayoutShare(Unit const* hitTarget)
{
    static constexpr uint32 BASE_LEVEL = 60;

    Creature const* creature = Object::ToCreature(hitTarget);
    if (!creature || creature->GetOwnerGUID().IsPlayer() || creature->GetLevel() <= BASE_LEVEL)
        return 1.0f;

    auto health = [](uint32 level) { return sDB2Manager.EvaluateExpectedStat(ExpectedStatType::CreatureHealth, level, -2, 0, CLASS_NONE, 0); };
    float const own = health(creature->GetLevel());
    return own > 0.0f ? std::min(health(BASE_LEVEL) / own, 1.0f) : 1.0f;
}

#endif
