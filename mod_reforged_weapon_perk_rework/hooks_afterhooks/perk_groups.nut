// =========================================================================================
// Weapon Perk Groups Rework (2 Perks per Weapon Category)
// =========================================================================================
// Runs in QueueBucket.AfterHooks strictly after Hardened's perk_groups.nut.
// Removes perk.mastery.* from all 12 weapon perk groups (and pg.rf_cleaver_enemy), sets
// the 2 reworked thematic perks at their new tiers, and refreshes PerkGroupIDs on
// ::Const.Perks.LookupMap.
// =========================================================================================

local function setTwoPerkTree( _pgID, _tier1, _perk1, _tier2, _perk2 )
{
	local pg = ::DynamicPerks.PerkGroups.findById(_pgID);
	if (pg == null) return;

	pg.m.Tree = [
		[],
		[],
		[],
		[],
		[],
		[],
		[]
	];
	pg.addPerk(_perk1, _tier1);
	pg.addPerk(_perk2, _tier2);
}

// Add universal Tier 4 "Weapon Mastery" perk to the General group (pg.rf_always_1, alongside Student)
local pgAlwaysGroup = ::DynamicPerks.PerkGroups.findById("pg.rf_always_1");
if (pgAlwaysGroup != null)
{
	while (pgAlwaysGroup.m.Tree.len() < 7)
	{
		pgAlwaysGroup.m.Tree.push([]);
	}
	pgAlwaysGroup.addPerk("perk.wpr_weapon_mastery", 4);
}

// All 12 weapon perk groups in pgc.rf_weapon
setTwoPerkTree("pg.rf_axe",       2, "perk.rf_dismantle",          6, "perk.rf_dismemberment");
setTwoPerkTree("pg.rf_bow",       2, "perk.rf_target_practice",    7, "perk.rf_trick_shooter");
setTwoPerkTree("pg.rf_cleaver",   2, "perk.rf_mauler",             6, "perk.rf_sanguinary");
setTwoPerkTree("pg.rf_crossbow",  2, "perk.rf_steady_brace",       5, "perk.rf_iron_sights");
setTwoPerkTree("pg.rf_dagger",    2, "perk.rf_between_the_ribs",   7, "perk.rf_swift_stabs");
setTwoPerkTree("pg.rf_flail",     3, "perk.rf_whirling_death",     7, "perk.rf_flail_spinner");
setTwoPerkTree("pg.rf_hammer",    3, "perk.rf_deep_impact",        6, "perk.rf_rattle");
setTwoPerkTree("pg.rf_mace",      3, "perk.rf_concussive_strikes", 5, "perk.rf_bone_breaker");
setTwoPerkTree("pg.rf_polearm",   2, "perk.rf_long_reach",         7, "perk.rf_leverage");
setTwoPerkTree("pg.rf_spear",     2, "perk.rf_through_the_gaps",   5, "perk.rf_king_of_all_weapons");
setTwoPerkTree("pg.rf_sword",     3, "perk.rf_tempo",              7, "perk.rf_en_garde");
setTwoPerkTree("pg.rf_throwing",  2, "perk.rf_hybridization",      5, "perk.rf_opportunist");

// Also remove perk.mastery.cleaver from the enemy cleaver perk group
local pgCleaverEnemy = ::DynamicPerks.PerkGroups.findById("pg.rf_cleaver_enemy");
if (pgCleaverEnemy != null && pgCleaverEnemy.hasPerk("perk.mastery.cleaver"))
{
	pgCleaverEnemy.removePerk("perk.mastery.cleaver");
}

// Re-calculate PerkGroupIDs on ::Const.Perks.LookupMap (matching DynamicPerks.PerkGroups.add:
// skip unnamed enemy-only groups like pg.rf_cleaver_enemy so they are never auto-detected on
// player perk trees or block removePerkGroup in mods like Learning Weapons).
foreach (perk in ::Const.Perks.LookupMap)
{
	perk.PerkGroupIDs <- [];
}

foreach (perkGroup in ::DynamicPerks.PerkGroups.getAll())
{
	if (perkGroup.getName() == "") continue;

	foreach (row in perkGroup.getTree())
	{
		foreach (perkID in row)
		{
			local perkDef = ::Const.Perks.findById(perkID);
			if (perkDef != null && perkDef.PerkGroupIDs.find(perkGroup.getID()) == null)
			{
				perkDef.PerkGroupIDs.push(perkGroup.getID());
			}
		}
	}
}
