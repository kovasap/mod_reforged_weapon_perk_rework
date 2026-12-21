// =========================================================================================
// Progressive Weapon-Tier Fatigue Cost Reduction Config
// =========================================================================================
// Replaces weapon mastery's 20% fatigue reduction with a weapon-tier-based bonus so players
// aren't locked into a single weapon category while keeping early-game stamina tight:
//   - Tier 1 weapons:  0% Fatigue cost reduction (1.0x)
//   - Tier 2 weapons: 10% Fatigue cost reduction (0.9x)
//   - Tier 3+ weapons (including Named & Legendary): 20% Fatigue cost reduction (0.8x)
//
// Set `EnableWeaponTierFatigueReduction = false` to disable this feature entirely.
// =========================================================================================

::WeaponPerkRework.Config <- {
	// Master toggle: set to false to turn off progressive weapon-tier fatigue reduction
	EnableWeaponTierFatigueReduction = true,

	// Fatigue cost multiplier applied to weapon skills by weapon tier (tier >= 3 uses Tier3)
	WeaponTierFatigueMult = {
		Tier1 = 1.0,
		Tier2 = 0.9,
		Tier3 = 0.8
	},

	// Fallback value thresholds for unknown/modded non-named weapons not listed below
	FallbackTier2MinValue = 500,
	FallbackTier3MinValue = 1500,

	// Explicit tier assignments for Vanilla, Reforged, and Hardened non-named weapons
	WeaponTierByID = {
		// ---- Axes (1H) ----
		"weapon.hatchet": 1,
		"weapon.crude_axe": 2,
		"weapon.hand_axe": 2,
		"weapon.axehammer": 2,
		"weapon.orc_axe": 3,
		"weapon.fighting_axe": 3,
		"weapon.rf_draugr_axe": 3,

		// ---- Axes (2H) ----
		"weapon.woodcutters_axe": 1,
		"weapon.rf_battle_axe": 2,
		"weapon.rf_draugr_battle_axe": 2,
		"weapon.longaxe": 3,
		"weapon.orc_axe_2h": 3,
		"weapon.heavy_rusty_axe": 3,
		"weapon.bardiche": 3,
		"weapon.greataxe": 3,
		"weapon.rf_poleaxe": 3,
		"weapon.rf_draugr_greataxe": 3,

		// ---- Bows ----
		"weapon.wonky_bow": 1,
		"weapon.goblin_bow": 1,
		"weapon.short_bow": 1,
		"weapon.goblin_heavy_bow": 2,
		"weapon.composite_bow": 2,
		"weapon.hunting_bow": 2,
		"weapon.war_bow": 3,
		"weapon.masterwork_bow": 3,

		// ---- Cleavers (1H) ----
		"weapon.butchers_cleaver": 1,
		"weapon.antler_cleaver": 1,
		"weapon.falx": 1,
		"weapon.battle_whip": 2,
		"weapon.thorned_whip": 2,
		"weapon.blunt_cleaver": 2,
		"weapon.scramasax": 2,
		"weapon.orc_cleaver": 3,
		"weapon.khopesh": 3,
		"weapon.military_cleaver": 3,
		"weapon.rf_draugr_cleaver": 3,

		// ---- Cleavers (2H) ----
		"weapon.two_handed_saif": 2,
		"weapon.rf_voulge": 2,
		"weapon.rf_draugr_voulge": 2,
		"weapon.rf_two_handed_falchion": 2,
		"weapon.rusty_warblade": 3,
		"weapon.crypt_cleaver": 3,
		"weapon.two_handed_scimitar": 3,
		"weapon.rf_great_khopesh": 3,
		"weapon.rf_kriegsmesser": 3,

		// ---- Crossbows & Firearms ----
		"weapon.light_crossbow": 1,
		"weapon.crossbow": 2,
		"weapon.firelance": 2,
		"weapon.goblin_crossbow": 3,
		"weapon.heavy_crossbow": 3,
		"weapon.handgonne": 3,

		// ---- Daggers ----
		"weapon.knife": 1,
		"weapon.goblin_notched_blade": 1,
		"weapon.dagger": 2,
		"weapon.rondel_dagger": 3,
		"weapon.qatal_dagger": 3,

		// ---- Flails (1H) ----
		"weapon.wooden_flail": 1,
		"weapon.reinforced_wooden_flail": 2,
		"weapon.flail": 3,
		"weapon.three_headed_flail": 3,

		// ---- Flails (2H & Poleflails) ----
		"weapon.two_handed_wooden_flail": 1,
		"weapon.rf_reinforced_wooden_poleflail": 2,
		"weapon.orc_flail_2h": 3,
		"weapon.two_handed_flail": 3,
		"weapon.rf_poleflail": 3,

		// ---- Hammers (1H) ----
		"weapon.pickaxe": 1,
		"weapon.military_pick": 2,
		"weapon.warhammer": 3,

		// ---- Hammers (2H) ----
		"weapon.two_handed_wooden_hammer": 1,
		"weapon.skull_hammer": 2,
		"weapon.polehammer": 3,
		"weapon.two_handed_hammer": 3,

		// ---- Maces (1H) ----
		"weapon.wooden_stick": 1,
		"weapon.bludgeon": 1,
		"weapon.claw_club": 1,
		"weapon.nomad_mace": 1,
		"weapon.orc_wooden_club": 1,
		"weapon.light_southern_mace": 2,
		"weapon.orc_metal_club": 2,
		"weapon.morning_star": 2,
		"weapon.goblin_staff": 2,
		"weapon.heavy_southern_mace": 3,
		"weapon.winged_mace": 3,
		"weapon.rf_draugr_shaman_staff": 3,

		// ---- Maces (2H) ----
		"weapon.goedendag": 1,
		"weapon.two_handed_spiked_mace": 2,
		"weapon.two_handed_mace": 2,
		"weapon.polemace": 3,
		"weapon.two_handed_flanged_mace": 3,
		"weapon.rf_orc_mace_2h": 3,

		// ---- Polearms & Banners ----
		"weapon.pitchfork": 1,
		"weapon.broken_bladed_pike": 1,
		"weapon.hooked_blade": 2,
		"weapon.bladed_pike": 2,
		"weapon.goblin_pike": 2,
		"weapon.pike": 2,
		"weapon.player_banner": 2,
		"weapon.faction_banner": 2,
		"weapon.warscythe": 3,
		"weapon.swordlance": 3,
		"weapon.billhook": 3,
		"weapon.rf_halberd": 3,

		// ---- Spears (1H & 2H) ----
		"weapon.militia_spear": 1,
		"weapon.goblin_spear": 1,
		"weapon.ancient_spear": 2,
		"weapon.boar_spear": 2,
		"weapon.warfork": 2,
		"weapon.fighting_spear": 3,
		"weapon.spetum": 3,
		"weapon.rf_swordstaff": 3,

		// ---- Swords (1H) ----
		"weapon.broken_ancient_sword": 1,
		"weapon.saif": 1,
		"weapon.shortsword": 1,
		"weapon.falchion": 2,
		"weapon.ancient_sword": 2,
		"weapon.goblin_falchion": 2,
		"weapon.scimitar": 2,
		"weapon.arming_sword": 2,
		"weapon.fencing_sword": 3,
		"weapon.shamshir": 3,
		"weapon.noble_sword": 3,
		"weapon.rf_draugr_sword": 3,

		// ---- Swords (2H) ----
		"weapon.longsword": 2,
		"weapon.rhomphaia": 2,
		"weapon.warbrand": 3,
		"weapon.greatsword": 3,
		"weapon.rf_greatsword": 3,
		"weapon.rf_estoc": 3,
		"weapon.exesword": 3,

		// ---- Throwables & Slings ----
		"weapon.throwing_spear": 1,
		"weapon.orc_javelin": 1,
		"weapon.staff_sling": 1,
		"weapon.goblin_spiked_balls": 2,
		"weapon.javelin": 2,
		"weapon.throwing_axe": 2,
		"weapon.nomad_sling": 2,
		"weapon.heavy_javelin": 3,
		"weapon.heavy_throwing_axe": 3,

		// ---- Instruments & Misc ----
		"weapon.lute": 1,
		"weapon.barbarian_drum": 1
	}
};
