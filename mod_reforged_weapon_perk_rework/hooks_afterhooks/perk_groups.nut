// =========================================================================================
// Ability-Based Weapon Perk Groups Rework
// =========================================================================================
// Runs in QueueBucket.AfterHooks strictly after Hardened's perk_groups.nut.
// Rebuilds all 12 weapon perk groups around ability-based unique and cross-weapon shared
// perks, moves Crippling Strikes to Tier 3 in Vigorous, cleans up pg.rf_cleaver_enemy,
// and refreshes PerkGroupIDs on ::Const.Perks.LookupMap (skipping unnamed enemy groups).
// =========================================================================================

local function setPerkGroupTree( _pgID, _entries )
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

	foreach (entry in _entries)
	{
		pg.addPerk(entry[1], entry[0]);
	}
}

// Move Crippling Strikes to Tier 3 in the Vigorous perk group
local pgVigorous = ::DynamicPerks.PerkGroups.findById("pg.rf_vigorous");
if (pgVigorous != null)
{
	if (pgVigorous.hasPerk("perk.crippling_strikes"))
	{
		pgVigorous.removePerk("perk.crippling_strikes");
	}
	pgVigorous.addPerk("perk.crippling_strikes", 3);
}

// 1. Axe
setPerkGroupTree("pg.rf_axe", [
	[2, "perk.rf_dismantle"],               // Shield Breaker (Shared)
	[3, "perk.wpr_disarming"],              // Disarming (Shared)
	[4, "perk.wpr_follow_through"],         // Follow Through (Shared)
	[5, "perk.wpr_hurricane_of_steel"],     // Hurricane of Steel (Shared)
	[6, "perk.rf_dismemberment"],           // Dismemberment
]);

// 2. Bow
setPerkGroupTree("pg.rf_bow", [
	[2, "perk.rf_target_practice"],         // Sniper
	[4, "perk.wpr_quick_shot"],             // Quick Shot
	[7, "perk.rf_trick_shooter"],           // Trick Arrows
]);

// 3. Cleaver
setPerkGroupTree("pg.rf_cleaver", [
	[2, "perk.rf_dismantle"],               // Shield Breaker (Shared)
	[2, "perk.rf_mauler"],                  // Finisher
	[3, "perk.wpr_disarming"],              // Disarming (Shared)
	[4, "perk.wpr_follow_through"],         // Follow Through (Shared)
	[6, "perk.rf_sanguinary"],              // Sanguinary
]);

// 4. Crossbow & Firearms
setPerkGroupTree("pg.rf_crossbow", [
	[2, "perk.rf_steady_brace"],            // Ready to go
	[5, "perk.rf_iron_sights"],             // Iron Sights
]);

// 5. Dagger
setPerkGroupTree("pg.rf_dagger", [
	[2, "perk.rf_between_the_ribs"],        // Fight Dirty
	[4, "perk.wpr_going_in_for_the_kill"],  // Going in for the Kill
	[7, "perk.rf_swift_stabs"],             // Hit and Run
]);

// 6. Flail
setPerkGroupTree("pg.rf_flail", [
	[2, "perk.mastery.flail"],              // Flail Mastery
	[2, "perk.rf_whirling_death"],          // Whirling Death
	[3, "perk.rf_concussive_strikes"],      // Shockwave (Shared)
	[5, "perk.wpr_hurricane_of_steel"],     // Hurricane of Steel (Shared)
	[7, "perk.rf_flail_spinner"],           // Flail Spinner
]);

// 7. Hammer
setPerkGroupTree("pg.rf_hammer", [
	[2, "perk.rf_dismantle"],               // Shield Breaker (Shared)
	[2, "perk.rf_deep_impact"],             // Breakthrough
	[3, "perk.rf_concussive_strikes"],      // Shockwave (Shared)
	[4, "perk.wpr_hammer_mastery"],         // Hammer Mastery
	[5, "perk.wpr_can_opener"],             // Can Opener (Shared)
	[6, "perk.rf_rattle"],                  // Full Force
]);

// 8. Mace
setPerkGroupTree("pg.rf_mace", [
	[2, "perk.rf_dismantle"],               // Shield Breaker (Shared)
	[3, "perk.rf_concussive_strikes"],      // Shockwave (Shared)
	[3, "perk.wpr_concussive_strikes"],     // Concussive Strikes
	[5, "perk.rf_bone_breaker"],            // Bone Breaker
]);

// 9. Polearm
setPerkGroupTree("pg.rf_polearm", [
	[2, "perk.rf_long_reach"],              // Long Reach
	[3, "perk.wpr_control_the_engagement"], // Control the Engagement (Shared)
	[5, "perk.wpr_can_opener"],             // Can Opener (Shared)
	[7, "perk.rf_leverage"],                // Leverage
]);

// 10. Spear
setPerkGroupTree("pg.rf_spear", [
	[3, "perk.wpr_stand_your_ground"],      // Stand Your Ground
	[3, "perk.wpr_control_the_engagement"], // Control the Engagement (Shared)
	[6, "perk.rf_through_the_gaps"],        // Through the Gaps
]);

// 11. Sword
setPerkGroupTree("pg.rf_sword", [
	[2, "perk.rf_dismantle"],               // Shield Breaker (Shared)
	[4, "perk.wpr_follow_through"],         // Follow Through (Shared)
	[4, "perk.rf_tempo"],                   // Tempo
	[7, "perk.rf_en_garde"],                // En Garde
]);

// 12. Throwable (Opportunist removed)
setPerkGroupTree("pg.rf_throwing", [
	[2, "perk.rf_dismantle"],               // Shield Breaker (Shared)
	[2, "perk.rf_hybridization"],           // Toolbox
	[5, "perk.wpr_catch"],                  // Catch!
]);

// Remove perk.mastery.cleaver from the enemy cleaver perk group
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
