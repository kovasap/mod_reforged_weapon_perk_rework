// =========================================================================================
// Unified Perk Descriptions Updates (FirstWorldInit, after Hardened)
// =========================================================================================
// Updates in-game perk descriptions for all 24 reworked weapon perks, Weapon Master, and
// the 12 enemy-only weapon masteries (removing the removed 20% fatigue reduction line).
// =========================================================================================

local adjustedDescriptions = [
	// =========================================================================
	// 1. AXE
	// =========================================================================
	{
		ID = "perk.rf_dismantle",
		Key = "RF_Dismantle",
		Description = ::UPD.getDescription({
			Fluff = "Strip them of their protection first!",
			Requirement = "Axe",
			Effects = [
				{
					Type = ::UPD.EffectType.Passive,
					Description = [
						"Deal " + ::MSU.Text.colorPositive("100%") + " more Shield Damage",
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
		ID = "perk.rf_dismemberment",
		Key = "RF_Dismemberment",
		Description = ::UPD.getDescription({
			Fluff = "Welcome to the chopping block!",
			Requirement = "Axe",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Deal " + ::MSU.Text.colorPositive("+20%") + " Armor Damage",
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
					"Bow Ranged Attacks have " + ::MSU.Text.colorPositive("+1") + " Range",
					"Your attacks are " + ::MSU.Text.colorPositive("50%") + " less likely to hit the [Cover|Concept.Cover], when you have no clear line of fire on your target",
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
						"All Bow Skills that you have not used yet this battle, have " + ::MSU.Text.colorPositive("+15%") + " [$ $|Concept.Hitchance]",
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
					"Once per [round|Concept.Round] during your [turn|Concept.Turn], when you move next to an [injured|Concept.InjuryTemporary] enemy, recover " + ::MSU.Text.colorPositive(3) + " [Action Points|Concept.ActionPoints]",
					"Deal " + ::MSU.Text.colorPositive("+50%") + " [$ $|Concept.CriticalDamage] when hitting an [$ $|Concept.Unarmed] character in the Body",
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
					"Non-AoE Attacks that inflict [$ $|Skill+bleeding_effect] inflict " + ::MSU.Text.colorPositive("5") + " additional stacks of [$ $|Skill+bleeding_effect]",
					"[$ $|Skill+disarm_skill] gains " + ::MSU.Text.colorPositive("+10%") + " [$ $|Concept.Hitchance]",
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
					"Your Crossbows and Firearms start each battle loaded, including those carried in the bag, if you have the correct ammunition equipped",
					"[$ $|Skill+reload_handgonne_skill] with [Handgonnes|Item+handgonne] costs " + ::MSU.Text.colorPositive("-1") + " [Action Point|Concept.ActionPoints]",
					"Gain " + ::MSU.Text.colorPositive("+1") + " [Vision|Concept.SightDistance] if you wear a Helmet with a vision penalty",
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
					Type = ::UPD.EffectType.Passive,
					Description = [
						"Gain " + ::MSU.Text.colorPositive("+1%") + " [chance to hit the head|Concept.ChanceToHitHead] for every 3 [$ $|Concept.Initiative] you have",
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
					"[$ $|Skill+puncture] and [$ $|Skill+deathblow_skill] cost " + ::MSU.Text.colorPositive("-1") + " [Action Point|Concept.ActionPoints]",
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
					"Dagger Attacks with a range of 1 tile can now target enemies up to 2 tiles away",
					"Attacking from 2 tiles away moves you 1 tile closer before the Attack",
					"If the Attack hits, you automatically return to your original tile",
					"Once per [round|Concept.Round], the first use of your offhand item [weighing|Concept.Weight] less than " + ::MSU.Text.colorPositive(10) + " costs no [Action Points|Concept.ActionPoints]",
				],
			}],
		}),
	},

	// =========================================================================
	// 6. FLAIL
	// =========================================================================
	{
		ID = "perk.rf_whirling_death",
		Key = "RF_WhirlingDeath",
		Description = ::UPD.getDescription({
			Fluff = "Create a whirlwind of death with the spinning head of your flail!",
			Requirement = "Flail",
			Effects = [
				{
					Type = ::UPD.EffectType.Passive,
					Description = [
						"After you use a Flail Skill, gain [$ $|Skill+rf_from_all_sides_effect]",
					],
				},
				{
					Type = ::UPD.EffectType.Active,
					Description = [
						"Unlock [$ $|Skill+hd_whirling_death_skill]",
					],
				},
			],
		}),
	},

	// =========================================================================
	// 7. HAMMER
	// =========================================================================
	{
		ID = "perk.rf_deep_impact",
		Key = "RF_DeepImpact",
		Description = ::UPD.getDescription({
			Fluff = "Clear a path with every strike, claiming the ground as your own.",
			Requirement = "Hammer",
			Effects = [
				{
					Type = ::UPD.EffectType.Passive,
					Description = [
						"[$ $|Skill+shatter_skill] gains " + ::MSU.Text.colorPositive("+5%") + " [$ $|Concept.Hitchance]",
						"Knockback chance with [$ $|Skill+shatter_skill] is equal to your [$ $|Concept.RangeSkill] as a percentage",
						"[$ $|Skill+shatter_skill] knocks enemies back an additional tile for every " + ::MSU.Text.colorNeutral("40") + " [$ $|Concept.RangeSkill] you have",
						"Stagger chance with [$ $|Skill+shatter_skill] is equal to your [$ $|Concept.Initiative] as a percentage",
					],
				},
				{
					Type = ::UPD.EffectType.Active,
					Description = [
						"Unlock [$ $|Skill+rf_pummel_skill]",
					],
				},
			],
		}),
	},
	{
		ID = "perk.rf_rattle",
		Key = "RF_Rattle",
		Description = ::UPD.getDescription({
			Fluff = "Leave nothing in reserve, strike with everything you\'ve got!",
			Requirement = "Hammer",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Whenever you use an Attack Skill during your [turn|Concept.Turn], spend all remaining [Action Points|Concept.ActionPoints] and deal " + ::MSU.Text.colorPositive("8%") + " more Damage and Shield Damage during that Skill for every [Action Point|Concept.ActionPoints] spent this way",
					"This bonus is " + ::MSU.Text.colorPositive("doubled") + " for one-handed weapons",
					::MSU.Text.colorPositive("50%") + " of the Armor Damage you deal to one body part is also dealt to the other body part",
				],
			}],
		}),
	},

	// =========================================================================
	// 8. MACE
	// =========================================================================
	{
		ID = "perk.rf_concussive_strikes",
		Key = "RF_ConcussiveStrikes",
		Description = ::UPD.getDescription({
			Fluff = "Crush one, and watch the shockwave rattle the rest!",
			Requirement = "Mace",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"[$ $|Skill+knock_out] and [$ $|Skill+knock_over_skill] have a " + ::MSU.Text.colorPositive("100%") + " chance to apply [$ $|Skill+stunned_effect]",
					"[$ $|Skill+strike_down_skill] [stuns|Skill+stunned_effect] the target for an additional [Turn|Concept.Turn]",
					"Whenever you [stun|Skill+stunned_effect] or kill an enemy, apply [$ $|Skill+dazed_effect] to all enemies adjacent to the target for " + ::MSU.Text.colorPositive(1) + " [turn|Concept.Turn]",
					"Whenever you hit a [Staggered|Skill+staggered_effect] character, apply [$ $|Skill+dazed_effect] for " + ::MSU.Text.colorPositive(1) + " [Turn|Concept.Turn]",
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
					"Enemies at a distance of 2 tiles, which you can target with any polearm skill, are [surrounded|Concept.Surrounding] by you, while it is not your [turn|Concept.Turn]",
					"Does not work while [$ $|Concept.Stunned] or [$ $|Skill+hd_dummy_morale_state_fleeing]",
					"[$ $|Skill+hook] and [$ $|Skill+repel] gain " + ::MSU.Text.colorPositive("+15%") + " [$ $|Concept.Hitchance]",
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
		ID = "perk.rf_through_the_gaps",
		Key = "RF_ThroughTheGaps",
		Description = ::UPD.getDescription({
			Fluff = "Learn to call your strikes and target gaps in your opponents\' armor!",
			Requirement = "Spear",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Your Attacks against targets with armor will always target the body part with the lowest armor",
					"You no longer deal [$ $|Concept.CriticalDamage] on a [hit to the head|Concept.ChanceToHitHead]",
					"[Reach Advantage|Concept.ReachAdvantage] grants an additional " + ::MSU.Text.colorizeMultWithText(::Reforged.Reach.ReachAdvantageMult) + " [$ $|Concept.MeleeSkill]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_king_of_all_weapons",
		Key = "RF_KingOfAllWeapons",
		Description = ::UPD.getDescription({
			Fluff = "Wield the spear with unmatched endurance!",
			Requirement = "Spear",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Your Spear Attacks cost no [Fatigue|Concept.Fatigue]",
					"[$ $|Skill+spearwall] can be used while [Engaged in Melee|Concept.ZoneOfControl] and is no longer disabled when enemies overcome it",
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
					Type = ::UPD.EffectType.Passive,
					Description = [
						"Have " + ::MSU.Text.colorPositive("10%") + " more [$ $|Concept.Initiative] until the start of your next [turn|Concept.Turn] whenever you move a tile during your [turn|Concept.Turn]",
						"Whenever you attack an enemy whose [turn|Concept.Turn] has already started, lower their [$ $|Concept.Initiative] by a stacking " + ::MSU.Text.colorNegative("15%") + " (up to " + ::MSU.Text.colorNegative("90%") + ") until the start of their next [turn|Concept.Turn]",
					],
				},
				{
					Type = ::UPD.EffectType.Active,
					Description = [
						"Unlock [$ $|Skill+rf_passing_step_skill]",
					],
				},
			],
		}),
	},

	// =========================================================================
	// 12. THROWABLE
	// =========================================================================
	{
		ID = "perk.rf_hybridization",
		Key = "RF_Hybridization",
		Description = ::UPD.getDescription({
			Fluff = "Every tool has its use.",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Unlock one extra [bag slot|Concept.BagSlots]. This does not work if you have [Weapon Master|Perk+perk_rf_weapon_master]",
					"Once per [round|Concept.Round], after you use a Throwable Attack, swapping any item becomes a free action",
					"Piercing Throwable Attacks apply [$ $|Skill+rf_arrow_to_the_knee_debuff_effect] when hitting the body",
					"Cutting Throwable Attacks apply [$ $|Skill+overwhelmed_effect]",
					"Headshots with Blunt Throwable Attacks apply [$ $|Skill+staggered_effect]. All hits with Blunt Throwable Attacks apply [$ $|Skill+stunned_effect] if already [$ $|Skill+staggered_effect]",
					"[$ $|Item+throwing_spear] deal " + ::MSU.Text.colorizeMultWithText(2.0) + " Damage to shields",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_opportunist",
		Key = "RF_Opportunist",
		Description = ::UPD.getDescription({
			Fluff = "Glide over terrain and strike before your enemies even see you coming.",
			Requirement = "Throwable",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Your first Throwable Attack each [round|Concept.Round] deals " + ::MSU.Text.colorizeMultWithText(1.3) + " Damage",
					"After moving 3 tiles during your [turn|Concept.Turn], Throwable Attacks cost " + ::MSU.Text.colorPositive(-5) + " [Action Points|Concept.ActionPoints], until you use a Throwable Attack, [wait|Concept.Wait] or end your [turn|Concept.Turn]",
					"Moving costs " + ::MSU.Text.colorPositive(-2) + " [Fatigue|Concept.Fatigue]",
				],
			}],
		}),
	},

	// =========================================================================
	// UNIVERSAL WEAPON MASTERY (new Tier 4 General perk)
	// =========================================================================
	{
		ID = "perk.wpr_weapon_mastery",
		Key = "WPR_WeaponMastery",
		Description = ::UPD.getDescription({
			Fluff = "Wield any weapon with practiced economy of motion.",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Weapon Skills cost " + ::MSU.Text.colorPositive("20%") + " less [Fatigue|Concept.Fatigue]",
				],
			}],
			Footer = ::MSU.Text.colorNegative("Cannot be unlocked if Keep it Simple is unlocked"),
		}),
	},

	// =========================================================================
	// KEEP IT SIMPLE (reworked Tier 1 Laborer perk, mutually exclusive with Weapon Mastery)
	// =========================================================================
	{
		ID = "perk.hd_keep_it_simple",
		Key = "HD_KeepItSimple",
		Description = ::UPD.getDescription({
			Fluff = "Not every problem needs a clever solution.",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Weapon Skills cost " + ::MSU.Text.colorPositive("15%") + " less [Fatigue|Concept.Fatigue] and gain " + ::MSU.Text.colorPositive("+5%") + " [$ $|Concept.Hitchance] with any weapon you do not have Weapon Mastery for",
				],
			}],
			Footer = ::MSU.Text.colorNegative("Prevents unlocking Weapon Mastery"),
		}),
	},

	// =========================================================================
	// WEAPON MASTER (updated unlock requirement: 2 weapon perks)
	// =========================================================================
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
			Footer = ::MSU.Text.colorNegative("This perk can only be unlocked after unlocking 2 weapon perks"),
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
		ID = "perk.mastery.flail",
		Key = "SpecFlail",
		Description = ::UPD.getDescription({
			Fluff = "Master flails and circumvent your opponent\'s shield.",
			Requirement = "Flail",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"After you use a Flail Skill, gain [$ $|Skill+rf_from_all_sides_effect]",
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
					"Whenever you hit a [Staggered|Skill+staggered_effect] character, apply [$ $|Skill+dazed_effect] for " + ::MSU.Text.colorPositive(1) + " [Turn|Concept.Turn]",
					"[$ $|Skill+knock_out] and [$ $|Skill+knock_over_skill] have a " + ::MSU.Text.colorPositive("100%") + " chance to apply [$ $|Skill+stunned_effect]",
					"[$ $|Skill+strike_down_skill] [stuns|Skill+stunned_effect] the target for an additional [Turn|Concept.Turn]",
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

foreach (description in adjustedDescriptions)
{
	::UPD.setDescription(description.ID, description.Key, ::Reforged.Mod.Tooltips.parseString(description.Description));
}
