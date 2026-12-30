// =========================================================================================
// Unified Perk Descriptions (UPD) Updates
// =========================================================================================
// Runs in QueueBucket.FirstWorldInit strictly after Hardened's perks_adjusted.nut so every
// reworked ability-based perk displays accurate, up-to-date UPD descriptions.
// =========================================================================================

local perks = [
	// =========================================================================
	// CROSS-WEAPON SHARED PERKS
	// =========================================================================
	{
		ID = "perk.rf_concussive_strikes",
		Key = "RF_ConcussiveStrikes",
		Description = ::UPD.getDescription({
			Fluff = "Crush one, and watch the shockwave rattle the rest!",
			Requirement = "Two-Handed non-reach Mace, Hammer, or Flail",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Whenever you [stun|Skill+stunned_effect] or kill an enemy, apply [$ $|Skill+dazed_effect] to all enemies adjacent to the target for " + ::MSU.Text.colorPositive(1) + " [turn|Concept.Turn]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_dismantle",
		Key = "RF_Dismantle",
		Description = ::UPD.getDescription({
			Fluff = "Strip them of their protection first!",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"[$ $|Skill+split_shield] and [$ $|Skill+throw_spear_skill] cost " + ::MSU.Text.colorPositive("20%") + " less [Fatigue|Concept.Fatigue]",
					"Deal " + ::MSU.Text.colorPositive("100%") + " more Shield Damage with [$ $|Skill+split_shield] and [$ $|Skill+throw_spear_skill]",
					"[$ $|Skill+split_shield] applies [$ $|Skill+dazed_effect] for " + ::MSU.Text.colorPositive(1) + " [turn|Concept.Turn]",
				],
			}],
		}),
	},
	{
		ID = "perk.wpr_disarming",
		Key = "WPR_Disarming",
		Description = ::UPD.getDescription({
			Fluff = "Wrench the steel right out of their grasp and punish the defenseless.",
			Requirement = "Axe or Cleaver",
			Effects = [
				{
					Type = ::UPD.EffectType.Active,
					Description = [
						"Unlock [$ $|Skill+hd_bearded_blade_skill] with Axes",
					],
				},
				{
					Type = ::UPD.EffectType.Passive,
					Description = [
						"[$ $|Skill+disarm_skill] and [$ $|Skill+hd_bearded_blade_skill] cost " + ::MSU.Text.colorPositive("20%") + " less [Fatigue|Concept.Fatigue] and gain " + ::MSU.Text.colorPositive("+10%") + " [$ $|Concept.Hitchance]",
						"Deal " + ::MSU.Text.colorPositive("+50%") + " [$ $|Concept.CriticalDamage] when hitting an [$ $|Concept.Unarmed] character in the Body",
					],
				},
			],
		}),
	},
	{
		ID = "perk.wpr_hurricane_of_steel",
		Key = "WPR_HurricaneOfSteel",
		Description = ::UPD.getDescription({
			Fluff = "Turn a reckless swing into a controlled storm of spinning steel.",
			Requirement = "Round Swing, Thresh, or any surrounding AoE attack",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"[$ $|Skill+round_swing], [$ $|Skill+thresh], and other surrounding AoE abilities cost " + ::MSU.Text.colorPositive("20%") + " less [Fatigue|Concept.Fatigue]",
					"[$ $|Skill+round_swing] gains " + ::MSU.Text.colorPositive("+5%") + " [$ $|Concept.Hitchance]",
					"After using an applicable ability, allow a single-tile movement for free, ignoring [Zone of Control|Concept.ZoneOfControl]",
					"If an ally is hit by an applicable ability, push them " + ::MSU.Text.colorPositive(1) + " tile away and deal only " + ::MSU.Text.colorPositive("20%") + " Damage to them",
				],
			}],
		}),
	},
	{
		ID = "perk.wpr_follow_through",
		Key = "WPR_FollowThrough",
		Description = ::UPD.getDescription({
			Fluff = "Carry the full weight of your arc straight through the last man standing.",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"[$ $|Skill+split], [$ $|Skill+swing], [$ $|Skill+rf_cleaving_split_skill], and [$ $|Skill+rf_cleaving_swing_skill] cost " + ::MSU.Text.colorPositive("20%") + " less [Fatigue|Concept.Fatigue]",
					"[$ $|Skill+split], [$ $|Skill+swing], [$ $|Skill+rf_cleaving_split_skill], and [$ $|Skill+rf_cleaving_swing_skill] gain " + ::MSU.Text.colorPositive("+10%") + " [$ $|Concept.Hitchance]",
					"Deal " + ::MSU.Text.colorPositive("+10%") + " more Damage (stacking) for every enemy already hit during the attack",
				],
			}],
		}),
	},
	{
		ID = "perk.crippling_strikes",
		Key = "CripplingStrikes",
		Description = ::UPD.getDescription({
			Fluff = "Aim for joints, tendons, and vital flesh to leave foes mangled.",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Lowers the [threshold|Concept.InjuryThreshold] to inflict [injuries|Concept.InjuryTemporary] by " + ::MSU.Text.colorPositive("33%"),
					"[$ $|Skill+gash_skill] and [$ $|Skill+rf_gouge_skill] cost " + ::MSU.Text.colorPositive("20%") + " less [Fatigue|Concept.Fatigue]",
					"[$ $|Skill+gash_skill] becomes " + ::MSU.Text.colorPositive("100%") + " more effective at inflicting [Injuries|Concept.Injury]",
				],
			}],
		}),
	},
	{
		ID = "perk.wpr_can_opener",
		Key = "WPR_CanOpener",
		Description = ::UPD.getDescription({
			Fluff = "No plate is thick enough to hold together for long.",
			Requirement = "Hammer or Polearm",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"[$ $|Skill+crush_armor], [$ $|Skill+demolish_armor_skill], and [$ $|Skill+rf_halberd_sunder_skill] cost " + ::MSU.Text.colorPositive("20%") + " less [Fatigue|Concept.Fatigue]",
					::MSU.Text.colorPositive("50%") + " of the Armor Damage you deal to one body part with [$ $|Skill+crush_armor], [$ $|Skill+demolish_armor_skill], or [$ $|Skill+rf_halberd_sunder_skill] is also dealt to the other body part",
				],
			}],
		}),
	},
	{
		ID = "perk.wpr_control_the_engagement",
		Key = "WPR_ControlTheEngagement",
		Description = ::UPD.getDescription({
			Fluff = "Where they stand is no longer up to them.",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"[$ $|Skill+hook] and [$ $|Skill+repel] cost " + ::MSU.Text.colorPositive("20%") + " less [Fatigue|Concept.Fatigue] and gain " + ::MSU.Text.colorPositive("+15%") + " [$ $|Concept.Hitchance]",
					"Trigger a positive [Morale Check|Concept.MoraleCheck] for all friendly characters that [$ $|Skill+hook] or [$ $|Skill+repel] moved an enemy away from",
					"If [$ $|Skill+hook] or [$ $|Skill+repel] moves an enemy next to a friendly character, that character deals " + ::MSU.Text.colorPositive("+20%") + " more Damage to the moved enemy with their first attack against them on their next [turn|Concept.Turn]",
					"Making an enemy take fall damage with [$ $|Skill+hook] or [$ $|Skill+repel] is guaranteed to cause an [injury|Concept.InjuryTemporary]",
				],
			}],
		}),
	},

	// =========================================================================
	// 1. AXE
	// =========================================================================
	{
		ID = "perk.rf_dismemberment",
		Key = "RF_Dismemberment",
		Description = ::UPD.getDescription({
			Fluff = "Welcome to the chopping block!",
			Requirement = "Axe",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"[$ $|Skill+chop], [$ $|Skill+split_man], and [$ $|Skill+rf_hew_skill] cost " + ::MSU.Text.colorPositive("20%") + " less [Fatigue|Concept.Fatigue]",
					"When inflicting an [injury|Concept.InjuryTemporary] with an Attack, if you meet the [threshold|Concept.InjuryThreshold] for the lowest possible [injury|Concept.InjuryTemporary], instead inflict one with the highest [threshold|Concept.InjuryThreshold]",
					"Gain " + ::MSU.Text.colorPositive("+20%") + " chance to hit the body part with the most [temporary injuries|Concept.InjuryTemporary]",
				],
			}],
		}),
	},

	// =========================================================================
	// 2. BOW
	// =========================================================================
	{
		ID = "perk.rf_target_practice",
		Key = "RF_TargetPractice",
		Description = ::UPD.getDescription({
			Fluff = "With the right focus, your arrows will find their way!",
			Requirement = "Bow",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"[$ $|Skill+aimed_shot] costs " + ::MSU.Text.colorPositive("20%") + " less [Fatigue|Concept.Fatigue] and has " + ::MSU.Text.colorPositive("+1") + " Range",
					"Your attacks are " + ::MSU.Text.colorPositive("50%") + " less likely to hit [Cover|Concept.Cover] when you have no clear line of fire on your target",
				],
			}],
		}),
	},
	{
		ID = "perk.wpr_quick_shot",
		Key = "WPR_QuickShot",
		Description = ::UPD.getDescription({
			Fluff = "Draw, loose, repeat—faster than they can close the gap.",
			Requirement = "Bow",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"[$ $|Skill+quick_shot] costs " + ::MSU.Text.colorPositive("20%") + " less [Fatigue|Concept.Fatigue] and " + ::MSU.Text.colorPositive("-1") + " [Action Point|Concept.ActionPoints]",
					"Every subsequent use of [$ $|Skill+quick_shot] on the same [turn|Concept.Turn] has " + ::MSU.Text.colorNegative("-10%") + " [$ $|Concept.Hitchance] (stacking)",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_trick_shooter",
		Key = "RF_TrickShooter",
		Description = ::UPD.getDescription({
			Fluff = "Never repeat the same trick twice!",
			Requirement = "Bow",
			Effects = [
				{
					Type = ::UPD.EffectType.Active,
					Description = [
						"Unlock [$ $|Skill+rf_arrow_to_the_knee_skill]",
						"Unlock [$ $|Skill+rf_flaming_arrows_skill]",
					],
				},
				{
					Type = ::UPD.EffectType.Passive,
					Description = [
						"[$ $|Skill+rf_arrow_to_the_knee_skill] and [$ $|Skill+rf_flaming_arrows_skill] cost " + ::MSU.Text.colorPositive("20%") + " less [Fatigue|Concept.Fatigue]",
						"All Bow Skills that you have not used yet this battle have " + ::MSU.Text.colorPositive("+15%") + " [$ $|Concept.Hitchance]",
					],
				},
			],
		}),
	},

	// =========================================================================
	// 3. CLEAVER
	// =========================================================================
	{
		ID = "perk.rf_mauler",
		Key = "RF_Mauler",
		Description = ::UPD.getDescription({
			Fluff = "The wounded are weakest!",
			Requirement = "Cleaver",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"[$ $|Skill+decapitate] costs " + ::MSU.Text.colorPositive("20%") + " less [Fatigue|Concept.Fatigue]",
					"Once per [round|Concept.Round] during your [turn|Concept.Turn], when you move next to an [injured|Concept.InjuryTemporary] enemy, recover " + ::MSU.Text.colorPositive(3) + " [Action Points|Concept.ActionPoints]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_sanguinary",
		Key = "RF_Sanguinary",
		Description = ::UPD.getDescription({
			Fluff = "Make it rain blood!",
			Requirement = "Cleaver",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"[$ $|Skill+cleave], [$ $|Skill+rf_heavy_cleave_skill], [$ $|Skill+rf_great_cleave_skill], [Voulge Cleave|Skill+rf_voulge_cleave_skill], and [$ $|Skill+whip_skill] cost " + ::MSU.Text.colorPositive("20%") + " less [Fatigue|Concept.Fatigue]",
					"Non-AoE Cleaver Attacks that inflict [$ $|Skill+bleeding_effect] inflict " + ::MSU.Text.colorPositive("5") + " additional stacks of [$ $|Skill+bleeding_effect]",
				],
			}],
		}),
	},

	// =========================================================================
	// 4. CROSSBOW & FIREARMS
	// =========================================================================
	{
		ID = "perk.rf_steady_brace",
		Key = "RF_SteadyBrace",
		Description = ::UPD.getDescription({
			Fluff = "Take the time to load before the fighting starts.",
			Requirement = "Crossbow or Firearm",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"[$ $|Skill+reload_bolt] and [$ $|Skill+reload_handgonne_skill] cost " + ::MSU.Text.colorPositive("20%") + " less [Fatigue|Concept.Fatigue]",
					"Your Crossbows and Firearms start each battle loaded, including those carried in the bag, if you have the correct ammunition equipped",
					"[$ $|Skill+reload_handgonne_skill] with [Handgonnes|Item+handgonne] costs " + ::MSU.Text.colorPositive("-1") + " [Action Point|Concept.ActionPoints]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_iron_sights",
		Key = "RF_IronSights",
		Description = ::UPD.getDescription({
			Fluff = "With a little tinkering, you\'ve managed to rig up sighting methods for your ranged weapons that allow more focused shots!",
			Requirement = "Crossbow or Firearm",
			Effects = [
				{
					Type = ::UPD.EffectType.Active,
					Description = [
						"Unlock [Take Aim|Skill+rf_take_aim_skill]",
					],
				},
				{
					Type = ::UPD.EffectType.Passive,
					Description = [
						"[Take Aim|Skill+rf_take_aim_skill], [$ $|Skill+shoot_bolt], [$ $|Skill+shoot_stake], [$ $|Skill+fire_handgonne_skill], and [$ $|Skill+ignite_firelance_skill] cost " + ::MSU.Text.colorPositive("20%") + " less [Fatigue|Concept.Fatigue]",
						"Gain " + ::MSU.Text.colorPositive("+1%") + " [chance to hit the head|Concept.ChanceToHitHead] for every 3 [$ $|Concept.Initiative] you have",
						"Gain " + ::MSU.Text.colorPositive("+1") + " [Vision|Concept.SightDistance] if you wear a Helmet with a vision penalty",
					],
				},
			],
		}),
	},

	// =========================================================================
	// 5. DAGGER
	// =========================================================================
	{
		ID = "perk.rf_between_the_ribs",
		Key = "RF_BetweenTheRibs",
		Description = ::UPD.getDescription({
			Fluff = "Striking when an enemy is distracted allows this character to aim for the vulnerable bits!",
			Requirement = "Dagger",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"For every character [surrounding|Concept.Surrounding] your target, except the first one, deal " + ::MSU.Text.colorPositive("10%") + " more Damage, gain " + ::MSU.Text.colorPositive("+10%") + " [$ $|Concept.ArmorPenetration] and " + ::MSU.Text.colorNegative("-10%") + " [chance to hit the head|Concept.ChanceToHitHead]",
					"Once per [round|Concept.Round], the first use of your offhand item [weighing|Concept.Weight] less than " + ::MSU.Text.colorPositive(10) + " costs no [Action Points|Concept.ActionPoints]",
				],
			}],
		}),
	},
	{
		ID = "perk.wpr_going_in_for_the_kill",
		Key = "WPR_GoingInForTheKill",
		Description = ::UPD.getDescription({
			Fluff = "Once they bleed, drive the blade straight home.",
			Requirement = "Dagger",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"[$ $|Skill+deathblow_skill] and [$ $|Skill+puncture] cost " + ::MSU.Text.colorPositive("20%") + " less [Fatigue|Concept.Fatigue] and " + ::MSU.Text.colorPositive("-1") + " [Action Point|Concept.ActionPoints]",
					"[$ $|Skill+puncture] deals " + ::MSU.Text.colorPositive("+10%") + " more Damage if the target is [injured|Concept.InjuryTemporary]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_swift_stabs",
		Key = "RF_SwiftStabs",
		Description = ::UPD.getDescription({
			Fluff = "Strike swiftly and vanish before your enemies can react!",
			Requirement = "Dagger",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"[$ $|Skill+stab] costs " + ::MSU.Text.colorPositive("20%") + " less [Fatigue|Concept.Fatigue]",
					"Dagger Attacks with a range of 1 tile can now target enemies up to 2 tiles away",
					"Attacking from 2 tiles away moves you 1 tile closer before the Attack",
					"If the Attack hits, you automatically return to your original tile",
				],
			}],
		}),
	},

	// =========================================================================
	// 6. FLAIL
	// =========================================================================
	{
		ID = "perk.mastery.flail",
		Key = "SpecFlail",
		Description = ::UPD.getDescription({
			Fluff = "Master flails and circumvent your opponent\'s shield.",
			Requirement = "Flail",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"[$ $|Skill+flail_skill], [$ $|Skill+lash_skill], [$ $|Skill+hail_skill], [$ $|Skill+cascade_skill], [$ $|Skill+pound], [Poleflail|Skill+rf_flail_pole_skill], and [Pole Lash|Skill+rf_lash_pole_skill] cost " + ::MSU.Text.colorPositive("20%") + " less [Fatigue|Concept.Fatigue]",
					"[$ $|Skill+lash_skill], [$ $|Skill+hail_skill], and [Pole Lash|Skill+rf_lash_pole_skill] ignore the defense bonus granted by shields, but not [$ $|Skill+shieldwall_effect]",
					"After you use a Flail Skill, gain [$ $|Skill+rf_from_all_sides_effect]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_whirling_death",
		Key = "RF_WhirlingDeath",
		Description = ::UPD.getDescription({
			Fluff = "Create a whirlwind of death with the spinning head of your flail!",
			Requirement = "Flail",
			Effects = [
				{
					Type = ::UPD.EffectType.Active,
					Description = [
						"Unlock [$ $|Skill+hd_whirling_death_skill]",
					],
				},
				{
					Type = ::UPD.EffectType.Passive,
					Description = [
						"[$ $|Skill+hd_whirling_death_skill] costs " + ::MSU.Text.colorPositive("20%") + " less [Fatigue|Concept.Fatigue]",
					],
				},
			],
		}),
	},

	// =========================================================================
	// 7. HAMMER
	// =========================================================================
	{
		ID = "perk.wpr_hammer_mastery",
		Key = "WPR_HammerMastery",
		Description = ::UPD.getDescription({
			Fluff = "Drive them back and leave them reeling.",
			Requirement = "Hammer",
			Effects = [
				{
					Type = ::UPD.EffectType.Active,
					Description = [
						"Unlock [$ $|Skill+rf_pummel_skill]",
					],
				},
				{
					Type = ::UPD.EffectType.Passive,
					Description = [
						"[$ $|Skill+rf_pummel_skill], [$ $|Skill+hammer], [Polehammer Batter|Skill+batter_skill], and [$ $|Skill+smite_skill] cost " + ::MSU.Text.colorPositive("20%") + " less [Fatigue|Concept.Fatigue]",
						"Whenever you hit a [Staggered|Skill+staggered_effect] character, apply [$ $|Skill+dazed_effect] for " + ::MSU.Text.colorPositive(1) + " [turn|Concept.Turn]",
					],
				},
			],
		}),
	},
	{
		ID = "perk.rf_deep_impact",
		Key = "RF_DeepImpact",
		Description = ::UPD.getDescription({
			Fluff = "Clear a path with every strike, claiming the ground as your own.",
			Requirement = "Hammer",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"[$ $|Skill+shatter_skill] costs " + ::MSU.Text.colorPositive("20%") + " less [Fatigue|Concept.Fatigue] and gains " + ::MSU.Text.colorPositive("+5%") + " [$ $|Concept.Hitchance]",
					"Knockback chance with [$ $|Skill+shatter_skill] is equal to your [$ $|Concept.RangeSkill] as a percentage",
					"[$ $|Skill+shatter_skill] knocks enemies back an additional tile for every " + ::MSU.Text.colorNeutral("40") + " [$ $|Concept.RangeSkill] you have",
					"Stagger chance with [$ $|Skill+shatter_skill] is equal to your [$ $|Concept.Initiative] as a percentage",
				],
			}],
		}),
	},

	// =========================================================================
	// 8. MACE
	// =========================================================================
	{
		ID = "perk.wpr_concussive_strikes",
		Key = "WPR_ConcussiveStrikes",
		Description = ::UPD.getDescription({
			Fluff = "One solid blow to the helm ends the fight.",
			Requirement = "Mace",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"[$ $|Skill+knock_out], [$ $|Skill+strike_down_skill], and [$ $|Skill+knock_over_skill] cost " + ::MSU.Text.colorPositive("20%") + " less [Fatigue|Concept.Fatigue]",
					"[$ $|Skill+knock_out] and [$ $|Skill+knock_over_skill] have a " + ::MSU.Text.colorPositive("100%") + " chance to apply [$ $|Skill+stunned_effect]",
					"[$ $|Skill+strike_down_skill] [stuns|Skill+stunned_effect] the target for an additional [turn|Concept.Turn]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_bone_breaker",
		Key = "RF_BoneBreaker",
		Description = ::UPD.getDescription({
			Fluff = "Snap, crunch, crumble. Music to your ears!",
			Requirement = "Mace Attack",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"[$ $|Skill+bash], [$ $|Skill+cudgel_skill], and [$ $|Skill+crumble_skill] cost " + ::MSU.Text.colorPositive("20%") + " less [Fatigue|Concept.Fatigue]",
					::MSU.Text.colorPositive("75%") + " of the Armor Damage you deal is treated as additional [Hitpoint|Concept.Hitpoints] Damage for the purpose of inflicting [injuries|Concept.InjuryTemporary]",
				],
			}],
		}),
	},

	// =========================================================================
	// 9. POLEARM
	// =========================================================================
	{
		ID = "perk.rf_long_reach",
		Key = "RF_LongReach",
		Description = ::UPD.getDescription({
			Fluff = "\'If the target is watchin\' the head of yer pike, they\'re sure not watchin\' their back!\'",
			Requirement = "Polearm",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"[$ $|Skill+strike_skill], [$ $|Skill+impale], [$ $|Skill+reap_skill], and [$ $|Skill+rupture] cost " + ::MSU.Text.colorPositive("20%") + " less [Fatigue|Concept.Fatigue]",
					"Enemies at a distance of 2 tiles, which you can target with any polearm skill, are [surrounded|Concept.Surrounding] by you, while it is not your [turn|Concept.Turn]",
					"Does not work while [$ $|Concept.Stunned] or [$ $|Skill+hd_dummy_morale_state_fleeing]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_leverage",
		Key = "RF_Leverage",
		Description = ::UPD.getDescription({
			Fluff = "Use the support of your comrades to amplify your strikes!",
			Requirement = "Polearm",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Your first Polearm Attack each [turn|Concept.Turn] costs " + ::MSU.Text.colorPositive("-1") + " [Action Point|Concept.ActionPoints] for every adjacent ally",
					"Gain [Bolster|Perk+perk_rf_bolster]",
				],
			}],
		}),
	},

	// =========================================================================
	// 10. SPEAR
	// =========================================================================
	{
		ID = "perk.wpr_stand_your_ground",
		Key = "WPR_StandYourGround",
		Description = ::UPD.getDescription({
			Fluff = "Plant your boots, lower the shaft, and let them break upon your point.",
			Requirement = "Spear",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"[$ $|Skill+spearwall] costs " + ::MSU.Text.colorPositive("20%") + " less [Fatigue|Concept.Fatigue]",
					"[$ $|Skill+spearwall] can be used while [Engaged in Melee|Concept.ZoneOfControl] and is no longer disabled when enemies overcome it",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_through_the_gaps",
		Key = "RF_ThroughTheGaps",
		Description = ::UPD.getDescription({
			Fluff = "Learn to call your strikes and target gaps in your opponents\' armor!",
			Requirement = "Spear",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"[$ $|Skill+thrust] and [$ $|Skill+prong_skill] cost " + ::MSU.Text.colorPositive("75%") + " less [Fatigue|Concept.Fatigue]",
					"Your Attacks against targets with armor will always target the body part with the lowest armor",
					"You no longer deal [$ $|Concept.CriticalDamage] on a [hit to the head|Concept.ChanceToHitHead]",
					"[Reach Advantage|Concept.ReachAdvantage] grants an additional " + ::MSU.Text.colorizeMultWithText(::Reforged.Reach.ReachAdvantageMult) + " [$ $|Concept.MeleeSkill]",
				],
			}],
		}),
	},

	// =========================================================================
	// 11. SWORD
	// =========================================================================
	{
		ID = "perk.rf_tempo",
		Key = "RF_Tempo",
		Description = ::UPD.getDescription({
			Fluff = "By keeping ahead of your opponent, you set the terms of engagement!",
			Requirement = "Sword",
			Effects = [
				{
					Type = ::UPD.EffectType.Active,
					Description = [
						"Unlock [$ $|Skill+rf_passing_step_skill]",
					],
				},
				{
					Type = ::UPD.EffectType.Passive,
					Description = [
						"[$ $|Skill+slash], [$ $|Skill+overhead_strike], [$ $|Skill+lunge_skill], [$ $|Skill+skewer_skill], [$ $|Skill+perforate_skill], [$ $|Skill+rf_sword_thrust_skill], [$ $|Skill+slash_lightning], and [$ $|Skill+rf_passing_step_skill] cost " + ::MSU.Text.colorPositive("20%") + " less [Fatigue|Concept.Fatigue]",
						"Have " + ::MSU.Text.colorPositive("10%") + " more [$ $|Concept.Initiative] until the start of your next [turn|Concept.Turn] whenever you move a tile during your [turn|Concept.Turn]",
						"Whenever you attack an enemy whose [turn|Concept.Turn] has already started, lower their [$ $|Concept.Initiative] by a stacking " + ::MSU.Text.colorNegative("15%") + " (up to " + ::MSU.Text.colorNegative("90%") + ") until the start of their next [turn|Concept.Turn]",
					],
				},
			],
		}),
	},
	{
		ID = "perk.rf_en_garde",
		Key = "RF_EnGarde",
		Description = ::UPD.getDescription({
			Fluff = "You\'ve become so well-practiced with a blade that attacking and defending are done congruously!",
			Requirement = "Sword",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"[$ $|Skill+riposte] costs " + ::MSU.Text.colorPositive("20%") + " less [Fatigue|Concept.Fatigue]",
					"Gain " + ::MSU.Text.colorPositive("+10") + " [$ $|Concept.MeleeSkill] while it is not your [turn|Concept.Turn]",
					"[$ $|Skill+riposte_effect] is no longer removed when you get hit or do a counter attack",
					"Recover " + ::MSU.Text.colorPositive("1") + " [Action Point|Concept.ActionPoints] whenever an enemy misses a Melee Attack against you",
				],
			}],
		}),
	},

	// =========================================================================
	// 12. THROWABLE
	// =========================================================================
	{
		ID = "perk.wpr_catch",
		Key = "WPR_Catch",
		Description = ::UPD.getDescription({
			Fluff = "Close in, let fly, and already have your next weapon in hand.",
			Requirement = "Throwable",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"All Throwable Attacks (except [$ $|Skill+throw_spear_skill]) cost " + ::MSU.Text.colorPositive("20%") + " less [Fatigue|Concept.Fatigue]",
					"Your first Throwable Attack each [round|Concept.Round] deals " + ::MSU.Text.colorizeMultWithText(1.3) + " Damage",
					"Once per [round|Concept.Round], after you use a Throwable Attack, swapping any item becomes a free action",
					"After moving 3 tiles during your [turn|Concept.Turn], Throwable Attacks cost " + ::MSU.Text.colorPositive(-5) + " [Action Points|Concept.ActionPoints], until you use a Throwable Attack, [wait|Concept.Wait] or end your [turn|Concept.Turn]",
				],
			}],
		}),
	},

	// =========================================================================
	// OTHER MODIFIED PERKS
	// =========================================================================
	{
		ID = "perk.hd_keep_it_simple",
		Key = "HD_KeepItSimple",
		Description = ::UPD.getDescription({
			Fluff = "Not every problem needs a clever solution.",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Abilities from any weapon type for which you have no perks cost " + ::MSU.Text.colorPositive("15%") + " less [Fatigue|Concept.Fatigue] and gain " + ::MSU.Text.colorPositive("+5%") + " [$ $|Concept.Hitchance]",
				],
			}],
			Footer = ::MSU.Text.colorNegative("Taking a shared weapon perk disables this effect for all weapon types in that perk; perks that discount specific weapon skills (such as Crippling Strikes for Gash/Gouge) also disable it for those skills"),
		}),
	},
	{
		ID = "perk.rf_professional",
		Key = "RF_Professional",
		Description = ::UPD.getDescription({
			Fluff = "I know what I\'m doing, I\'m a professional.",
			Effects = [
				{
					Type = ::UPD.EffectType.Passive,
					Description = [
						"Removes all tier requirements for weapon [perks|Concept.Perk]",
						"Gain " + ::MSU.Text.colorNegative("10%") + " less [Experience|Concept.Experience]",
					],
				},
				{
					Type = ::UPD.EffectType.OneTimeEffect,
					Description = [
						"Gain " + ::MSU.Text.colorPositive(1) + " [perk point|Concept.Perk] when you reach [Level|Concept.Level] 11",
					],
				},
			],
			Footer = ::MSU.Text.colorNegative("This perk cannot be refunded"),
		}),
	},
	{
		ID = "perk.rf_weapon_master",
		Key = "RF_WeaponMaster",
		Description = ::UPD.getDescription({
			Fluff = "Weapons are like tools, tailor-made to accomplish specific tasks.",
			Requirement = "Non-Hybrid Weapon",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Unlock one extra [bag slot|Concept.BagSlots]",
					"If you have the weapon group for your equipped weapon, gain all weapon perks from that perk group",
				],
			}],
			Footer = ::MSU.Text.colorNegative("This perk can only be unlocked after unlocking 2 other weapon perks"),
		}),
	},

	// =========================================================================
	// LEGACY / ENEMY-ONLY MASTERIES (remove 20% Fatigue line from tooltips)
	// =========================================================================
	{
		ID = "perk.mastery.axe",
		Key = "SpecAxe",
		Description = ::UPD.getDescription({
			Fluff = "Master combat with axes and destroying shields",
			Requirement = "Axe",
			Effects = [
				{
					Type = ::UPD.EffectType.Passive,
					Description = [
						"[$ $|Skill+round_swing] gains " + ::MSU.Text.colorPositive("+5%") + " [$ $|Concept.Hitchance]",
						"[$ $|Skill+split_shield] applies [$ $|Skill+dazed_effect] for " + ::MSU.Text.colorPositive(1) + " [turn|Concept.Turn]",
					],
				},
				{
					Type = ::UPD.EffectType.Active,
					Description = [
						"Unlock [$ $|Skill+hd_bearded_blade_skill]",
					],
				},
			],
		}),
	},
	{
		ID = "perk.mastery.bow",
		Key = "SpecBow",
		Description = ::UPD.getDescription({
			Fluff = "Master the art of archery and pelting your opponents with arrows from afar.",
			Requirement = "Bow",
			Effects = [
				{
					Type = ::UPD.EffectType.Passive,
					Description = [
						"Bow Ranged Attacks have " + ::MSU.Text.colorPositive("+1") + " Range",
					],
				},
				{
					Type = ::UPD.EffectType.Active,
					Description = [
						"Unlock [$ $|Skill+rf_arrow_to_the_knee_skill]",
					],
				},
			],
		}),
	},
	{
		ID = "perk.mastery.cleaver",
		Key = "SpecCleaver",
		Description = ::UPD.getDescription({
			Fluff = "Master cleavers and fight with a bloodlust.",
			Requirement = "Cleaver",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"[$ $|Skill+disarm_skill] gains " + ::MSU.Text.colorPositive("+10%") + " [$ $|Concept.Hitchance]",
					"Deal " + ::MSU.Text.colorPositive("+50%") + " [$ $|Concept.CriticalDamage] when hitting an [$ $|Concept.Unarmed] character in the Body",
				],
			}],
		}),
	},
	{
		ID = "perk.mastery.crossbow",
		Key = "SpecCrossbow",
		Description = ::UPD.getDescription({
			Fluff = "Master crossbows and firearms, and how best to aim.",
			Requirement = "Crossbow or Firearm",
			Effects = [
				{
					Type = ::UPD.EffectType.Passive,
					Description = [
						"Gain " + ::MSU.Text.colorPositive("+1") + " [Vision|Concept.SightDistance] if you wear a Helmet with a vision penalty",
						"[$ $|Skill+reload_handgonne_skill] with [Handgonnes|Item+handgonne] costs " + ::MSU.Text.colorPositive("-1") + " [Action Point|Concept.ActionPoints]",
					],
				},
				{
					Type = ::UPD.EffectType.Active,
					Description = [
						"Unlock [Take Aim|Skill+rf_take_aim_skill]",
					],
				},
			],
		}),
	},
	{
		ID = "perk.mastery.dagger",
		Key = "SpecDagger",
		Description = ::UPD.getDescription({
			Fluff = "Master swift and versatile daggers",
			Requirement = "Dagger",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"[$ $|Skill+puncture] and [$ $|Skill+deathblow_skill] cost " + ::MSU.Text.colorPositive("-1") + " [Action Point|Concept.ActionPoints]",
					"Once per [round|Concept.Round], the first use of your offhand item [weighing|Concept.Weight] less than " + ::MSU.Text.colorPositive(10) + " costs no [Action Points|Concept.ActionPoints]",
				],
			}],
		}),
	},
	{
		ID = "perk.mastery.hammer",
		Key = "SpecHammer",
		Description = ::UPD.getDescription({
			Fluff = "Master hammers and fighting against heavily armored opponents.",
			Requirement = "Hammer",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"[$ $|Skill+shatter_skill] gains " + ::MSU.Text.colorPositive("+5%") + " [$ $|Concept.Hitchance]",
					::MSU.Text.colorPositive("50%") + " of the Armor Damage you deal to one body part is also dealt to the other body part",
				],
			}],
		}),
	},
	{
		ID = "perk.mastery.mace",
		Key = "SpecMace",
		Description = ::UPD.getDescription({
			Fluff = "Master maces to beat your opponents into submission, armored or not.",
			Requirement = "Mace",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Whenever you hit a [Staggered|Skill+staggered_effect] character, apply [$ $|Skill+dazed_effect] for " + ::MSU.Text.colorPositive(1) + " [turn|Concept.Turn]",
					"[$ $|Skill+knock_out] and [$ $|Skill+knock_over_skill] have a " + ::MSU.Text.colorPositive("100%") + " chance to apply [$ $|Skill+stunned_effect]",
					"[$ $|Skill+strike_down_skill] [stuns|Skill+stunned_effect] the target for an additional [turn|Concept.Turn]",
				],
			}],
		}),
	},
	{
		ID = "perk.mastery.polearm",
		Key = "SpecPolearm",
		Description = ::UPD.getDescription({
			Fluff = "Master polearms and keeping the enemy at bay",
			Requirement = "Polearm",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"[$ $|Skill+hook] and [$ $|Skill+repel] gain " + ::MSU.Text.colorPositive("+15%") + " [$ $|Concept.Hitchance]",
					"Gain [Bolster|Perk+perk_rf_bolster]",
				],
			}],
		}),
	},
	{
		ID = "perk.mastery.spear",
		Key = "SpecSpear",
		Description = ::UPD.getDescription({
			Fluff = "Master fighting with spears and keeping the enemy at bay",
			Requirement = "Spear",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"[$ $|Skill+spearwall] can be used while [Engaged in Melee|Concept.ZoneOfControl] and is no longer disabled when enemies overcome it",
					"[Reach Advantage|Concept.ReachAdvantage] grants an additional " + ::MSU.Text.colorizeMultWithText(::Reforged.Reach.ReachAdvantageMult) + " [$ $|Concept.MeleeSkill]",
				],
			}],
		}),
	},
	{
		ID = "perk.mastery.sword",
		Key = "SpecSword",
		Description = ::UPD.getDescription({
			Fluff = "Master the art of swordfighting and using your opponent\'s mistakes to your advantage",
			Requirement = "Sword",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"[$ $|Skill+gash_skill] becomes " + ::MSU.Text.colorPositive("100%") + " more effective at inflicting [Injuries|Concept.Injury]",
					"[$ $|Skill+split] and [$ $|Skill+swing] gain " + ::MSU.Text.colorPositive("+10%") + " [$ $|Concept.Hitchance]",
					"Whenever you attack an enemy whose [turn|Concept.Turn] has already started, lower their [$ $|Concept.Initiative] by a stacking " + ::MSU.Text.colorNegative("15%") + " (up to " + ::MSU.Text.colorNegative("90%") + ") until the start of their next [turn|Concept.Turn]",
				],
			}],
		}),
	},
	{
		ID = "perk.mastery.throwing",
		Key = "SpecThrowing",
		Description = ::UPD.getDescription({
			Fluff = "Master throwing weapons to wound or kill the enemy before they even get close",
			Requirement = "Throwable",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Your first Throwable Attack each [round|Concept.Round] deals " + ::MSU.Text.colorizeMultWithText(1.3) + " Damage",
					"Once per [round|Concept.Round], after you use a Throwable Attack, swapping any item becomes a free action",
				],
			}],
		}),
	},
];

local updatedByID = {};
foreach (entry in perks)
{
	local perkDef = ::Const.Perks.findById(entry.ID);
	if (perkDef == null) continue;

	local parsed = ::Reforged.Mod.Tooltips.parseString(entry.Description);
	::Const.Strings.PerkDescription[entry.Key] <- parsed;
	::UPD.setDescription(entry.ID, entry.Key, parsed);
	updatedByID[entry.ID] <- parsed;
}

// Refresh cached descriptions on any player characters loaded before FirstWorldInit
// (e.g. first campaign loaded after launching the game, after Hardened refreshes EarlyPlayerCharacters)
if (("World" in ::getroottable()) && ::World != null && ::World.getPlayerRoster() != null)
{
	foreach (bro in ::World.getPlayerRoster().getAll())
	{
		if (::MSU.isNull(bro)) continue;

		foreach (skill in bro.getSkills().m.Skills)
		{
			if (!skill.isType(::Const.SkillType.Perk)) continue;

			local id = skill.getID();
			if (id in updatedByID)
			{
				skill.m.Description = updatedByID[id];
				skill.setBaseValue("Description", updatedByID[id]);
			}
		}
	}
}
