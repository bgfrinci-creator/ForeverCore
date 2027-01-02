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

#ifndef TRINITY_CLASSIC_MANA_COST_H
#define TRINITY_CLASSIC_MANA_COST_H

#include "DB2Structure.h"
#include "SpellInfo.h"
#include "Unit.h"

// Base mana cost of a spell (flat cost plus the percentage of base mana), before cost modifiers
inline int32 GetClassicBaseManaCost(SpellInfo const* spellInfo, Unit const* caster)
{
    for (SpellPowerEntry const* power : spellInfo->PowerCosts)
    {
        if (!power || power->PowerType != POWER_MANA)
            continue;

        int32 cost = power->ManaCost;
        if (power->PowerCostPct > 0.0f)
            cost += int32(CalculatePct(float(caster->GetCreateMana()), power->PowerCostPct));
        return cost;
    }
    return 0;
}

#endif
