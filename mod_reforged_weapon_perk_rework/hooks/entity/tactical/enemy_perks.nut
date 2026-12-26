// =========================================================================================
// Enemy & NPC Weapon Perk Migration
// =========================================================================================
// Ensures every non-player actor across Vanilla, Reforged, Hardened (and 3rd-party mods)
// uses the reworked perks from this mod instead of deleted weapon masteries or removed/split
// perks:
//   1. Replaces ::Reforged.Skills.addMasteryOfWeapon so all NPCs calling
//      addMasteryOfEquippedWeapon receive the reworked ability perks matching their weapon.
//   2. Hooks tactical_entity_manager.RF_onSpawn to migrate any remaining deleted perks
//      (perk.mastery.*, perk.rf_opportunist, perk.rf_king_of_all_weapons) and split perks
//      (perk.rf_deep_impact on 1H/2H hammers, perk.rf_concussive_strikes on 1H maces,
//      perk.mastery.flail with Thresh) on every spawned non-player actor.
//   3. Fixes Hardened's typo in cultist.nut (`rf_perk_sanguinary` -> `perk_rf_sanguinary`).
// =========================================================================================

local function addPerkIfMissing( _actor, _perkID, _script )
{
	local skills = _actor.getSkills();
	if (skills.hasSkill(_perkID)) return false;

	local perk = ::new(_script);
	skills.add(perk);

	// Ready to go reloads crossbows/firearms in onCombatStarted, which may already have run
	// when added during onSpawned — trigger reload immediately during active combat.
	if (_perkID == "perk.rf_steady_brace" && ::Tactical.isActive() && ("reloadCrossbowsAndFirearms" in perk))
	{
		perk.reloadCrossbowsAndFirearms();
	}

	return true;
}

local function collectCarriedWeapons( _actor, _weaponType = null )
{
	local weapons = [];
	local items = _actor.getItems();
	if (::MSU.isNull(items)) return weapons;

	local mainhand = items.getItemAtSlot(::Const.ItemSlot.Mainhand);
	if (mainhand != null && mainhand.isItemType(::Const.Items.ItemType.Weapon))
	{
		if (_weaponType == null || mainhand.isWeaponType(_weaponType))
		{
			weapons.push(mainhand);
		}
	}

	foreach (bagItem in items.getAllItemsAtSlot(::Const.ItemSlot.Bag))
	{
		if (bagItem != null && bagItem.isItemType(::Const.Items.ItemType.Weapon))
		{
			if (_weaponType == null || bagItem.isWeaponType(_weaponType))
			{
				weapons.push(bagItem);
			}
		}
	}

	return weapons;
}

local function isSunderSkill( _skill )
{
	if (_skill == null || !_skill.isActive()) return false;
	return (("ClassName" in _skill) && _skill.ClassName == "rf_halberd_sunder_skill") || _skill.getName() == "Sunder";
}

local function weaponHasAnySkillID( _actor, _weapon, _skillIDs )
{
	if (_weapon != null && _weapon.m.SkillPtrs.len() > 0)
	{
		foreach (skill in _weapon.m.SkillPtrs)
		{
			if (skill != null && _skillIDs.find(skill.getID()) != null) return true;
		}
		return false;
	}

	// Fallback for actors queried without a specific equipped weapon reference
	foreach (skill in _actor.getSkills().getAllSkillsOfType(::Const.SkillType.Active))
	{
		if (_weapon != null && skill.getItem() != _weapon) continue;
		if (_skillIDs.find(skill.getID()) != null) return true;
	}

	return false;
}

local function weaponHasSunder( _actor, _weapon )
{
	if (_weapon != null && _weapon.m.SkillPtrs.len() > 0)
	{
		foreach (skill in _weapon.m.SkillPtrs)
		{
			if (isSunderSkill(skill)) return true;
		}
		return false;
	}

	foreach (skill in _actor.getSkills().getAllSkillsOfType(::Const.SkillType.Active))
	{
		if (_weapon != null && skill.getItem() != _weapon) continue;
		if (isSunderSkill(skill)) return true;
	}

	return false;
}

// Check across a list of carried weapons (equipped skills first, ID fallbacks for unequipped bag items)
local function weaponsHaveAnySkill( _actor, _weapons, _skillIDs )
{
	foreach (w in _weapons)
	{
		if (weaponHasAnySkillID(_actor, w, _skillIDs)) return true;
	}
	return false;
}

local function weaponsHaveSunder( _actor, _weapons )
{
	foreach (w in _weapons)
	{
		if (weaponHasSunder(_actor, w)) return true;
	}
	return false;
}

local function isBagWeaponUnequipped( _weapon )
{
	return _weapon != null && _weapon.m.SkillPtrs.len() == 0;
}

local function applyAxeMasteryReplacements( _actor, _weapons )
{
	local changed = false;
	changed = addPerkIfMissing(_actor, "perk.wpr_disarming", "scripts/skills/perks/perk_wpr_disarming") || changed;

	local hasSplitShield = weaponsHaveAnySkill(_actor, _weapons, ["actives.split_shield"]);
	local hasRoundSwing = weaponsHaveAnySkill(_actor, _weapons, ["actives.round_swing"]);
	local hasSplit = weaponsHaveAnySkill(_actor, _weapons, ["actives.split", "actives.split_axe"]);
	local hasCanOpener = weaponsHaveAnySkill(_actor, _weapons, ["actives.demolish_armor", "actives.crush_armor"]) || weaponsHaveSunder(_actor, _weapons);

	// Fallback for unequipped axes sitting in bag
	foreach (w in _weapons)
	{
		if (!isBagWeaponUnequipped(w)) continue;
		local id = w.getID();
		if (id.find("halberd") != null)
		{
			hasCanOpener = true;
		}
		else
		{
			hasSplitShield = true;
			if (id.find("bardiche") != null) hasSplit = true;
			if (id.find("greataxe") != null || id.find("orc_axe_2h") != null || id.find("heavy_rusty_axe") != null || id.find("battle_axe") != null) hasRoundSwing = true;
		}
	}

	if (hasSplitShield)
	{
		changed = addPerkIfMissing(_actor, "perk.rf_dismantle", "scripts/skills/perks/perk_rf_dismantle") || changed;
	}
	if (hasRoundSwing)
	{
		changed = addPerkIfMissing(_actor, "perk.wpr_hurricane_of_steel", "scripts/skills/perks/perk_wpr_hurricane_of_steel") || changed;
	}
	if (hasSplit)
	{
		changed = addPerkIfMissing(_actor, "perk.wpr_follow_through", "scripts/skills/perks/perk_wpr_follow_through") || changed;
	}
	if (hasCanOpener)
	{
		changed = addPerkIfMissing(_actor, "perk.wpr_can_opener", "scripts/skills/perks/perk_wpr_can_opener") || changed;
	}

	return changed;
}

local function applyBowMasteryReplacements( _actor )
{
	local changed = false;
	changed = addPerkIfMissing(_actor, "perk.rf_target_practice", "scripts/skills/perks/perk_rf_target_practice") || changed;
	changed = addPerkIfMissing(_actor, "perk.wpr_quick_shot", "scripts/skills/perks/perk_wpr_quick_shot") || changed;
	return changed;
}

local function applyCleaverMasteryReplacements( _actor, _weapons )
{
	local changed = false;
	changed = addPerkIfMissing(_actor, "perk.wpr_disarming", "scripts/skills/perks/perk_wpr_disarming") || changed;

	local hasFollowThrough = weaponsHaveAnySkill(_actor, _weapons, ["actives.rf_cleaving_split", "actives.rf_cleaving_swing", "actives.split", "actives.swing"]);
	local hasGashOrGouge = weaponsHaveAnySkill(_actor, _weapons, ["actives.gash", "actives.rf_gouge"]);
	local hasSplitShield = weaponsHaveAnySkill(_actor, _weapons, ["actives.split_shield"]);

	foreach (w in _weapons)
	{
		if (!isBagWeaponUnequipped(w)) continue;
		local id = w.getID();
		if (id.find("voulge") != null || id.find("butcher") != null) hasGashOrGouge = true;
		if (id.find("great_khopesh") != null || id.find("kriegsmesser") != null || id.find("two_handed_falchion") != null) hasFollowThrough = true;
	}

	if (hasFollowThrough)
	{
		changed = addPerkIfMissing(_actor, "perk.wpr_follow_through", "scripts/skills/perks/perk_wpr_follow_through") || changed;
	}
	if (hasGashOrGouge)
	{
		changed = addPerkIfMissing(_actor, "perk.crippling_strikes", "scripts/skills/perks/perk_crippling_strikes") || changed;
	}
	if (hasSplitShield)
	{
		changed = addPerkIfMissing(_actor, "perk.rf_dismantle", "scripts/skills/perks/perk_rf_dismantle") || changed;
	}

	return changed;
}

local function applyCrossbowMasteryReplacements( _actor, _weapons )
{
	local changed = false;
	changed = addPerkIfMissing(_actor, "perk.rf_iron_sights", "scripts/skills/perks/perk_rf_iron_sights") || changed;

	local hasReload = weaponsHaveAnySkill(_actor, _weapons, ["actives.reload_bolt", "actives.reload_handgonne"]);
	foreach (w in _weapons)
	{
		if (!isBagWeaponUnequipped(w)) continue;
		if (w.isWeaponType(::Const.Items.WeaponType.Crossbow) || w.getID().find("handgonne") != null)
		{
			hasReload = true;
		}
	}

	if (hasReload || _weapons.len() == 0)
	{
		changed = addPerkIfMissing(_actor, "perk.rf_steady_brace", "scripts/skills/perks/perk_rf_steady_brace") || changed;
	}

	return changed;
}

local function applyDaggerMasteryReplacements( _actor, _weapons )
{
	local changed = false;
	changed = addPerkIfMissing(_actor, "perk.rf_between_the_ribs", "scripts/skills/perks/perk_rf_between_the_ribs") || changed;

	local hasKillSkill = weaponsHaveAnySkill(_actor, _weapons, ["actives.deathblow", "actives.puncture"]);
	if (hasKillSkill || _weapons.len() == 0)
	{
		changed = addPerkIfMissing(_actor, "perk.wpr_going_in_for_the_kill", "scripts/skills/perks/perk_wpr_going_in_for_the_kill") || changed;
	}
	else
	{
		foreach (w in _weapons)
		{
			if (isBagWeaponUnequipped(w))
			{
				changed = addPerkIfMissing(_actor, "perk.wpr_going_in_for_the_kill", "scripts/skills/perks/perk_wpr_going_in_for_the_kill") || changed;
				break;
			}
		}
	}

	return changed;
}

local function applyFlailMasteryReplacements( _actor, _weapons )
{
	local changed = false;
	changed = addPerkIfMissing(_actor, "perk.mastery.flail", "scripts/skills/perks/perk_mastery_flail") || changed;

	local hasThresh = weaponsHaveAnySkill(_actor, _weapons, ["actives.thresh"]);
	foreach (w in _weapons)
	{
		if (!isBagWeaponUnequipped(w)) continue;
		if (w.isItemType(::Const.Items.ItemType.TwoHanded) && w.isAoE()) hasThresh = true;
	}

	if (hasThresh)
	{
		changed = addPerkIfMissing(_actor, "perk.wpr_hurricane_of_steel", "scripts/skills/perks/perk_wpr_hurricane_of_steel") || changed;
	}

	return changed;
}

local function applyHammerMasteryReplacements( _actor, _weapons )
{
	local changed = false;
	changed = addPerkIfMissing(_actor, "perk.wpr_can_opener", "scripts/skills/perks/perk_wpr_can_opener") || changed;

	if (weaponsHaveAnySkill(_actor, _weapons, ["actives.split_shield"]))
	{
		changed = addPerkIfMissing(_actor, "perk.rf_dismantle", "scripts/skills/perks/perk_rf_dismantle") || changed;
	}

	return changed;
}

local function applyMaceMasteryReplacements( _actor )
{
	return addPerkIfMissing(_actor, "perk.wpr_concussive_strikes", "scripts/skills/perks/perk_wpr_concussive_strikes");
}

local function applyPolearmMasteryReplacements( _actor, _weapons )
{
	local changed = false;
	local addedAny = false;

	local hasControl = weaponsHaveAnySkill(_actor, _weapons, ["actives.hook", "actives.repel"]);
	local hasCanOpener = weaponsHaveAnySkill(_actor, _weapons, ["actives.demolish_armor", "actives.crush_armor"]) || weaponsHaveSunder(_actor, _weapons);
	local hasLongReach = weaponsHaveAnySkill(_actor, _weapons, ["actives.impale", "actives.reap", "actives.rupture"]);

	// Count Strike only when it is not Halberd's Sunder
	if (!hasLongReach)
	{
		foreach (w in _weapons)
		{
			foreach (skill in w.m.SkillPtrs)
			{
				if (skill != null && skill.getID() == "actives.strike" && !isSunderSkill(skill))
				{
					hasLongReach = true;
					break;
				}
			}
			if (hasLongReach) break;
		}
	}

	foreach (w in _weapons)
	{
		if (!isBagWeaponUnequipped(w)) continue;
		local id = w.getID();
		if (id.find("billhook") != null || id.find("hooked_blade") != null || id.find("pike") != null || id.find("pitchfork") != null) hasControl = true;
		if (id.find("polehammer") != null || id.find("halberd") != null) hasCanOpener = true;
		if (id.find("polehammer") == null) hasLongReach = true;
	}

	if (hasControl)
	{
		changed = addPerkIfMissing(_actor, "perk.wpr_control_the_engagement", "scripts/skills/perks/perk_wpr_control_the_engagement") || changed;
		addedAny = true;
	}
	if (hasCanOpener)
	{
		changed = addPerkIfMissing(_actor, "perk.wpr_can_opener", "scripts/skills/perks/perk_wpr_can_opener") || changed;
		addedAny = true;
	}
	if (hasLongReach || !addedAny)
	{
		changed = addPerkIfMissing(_actor, "perk.rf_long_reach", "scripts/skills/perks/perk_rf_long_reach") || changed;
	}

	return changed;
}

local function applySpearMasteryReplacements( _actor, _weapons )
{
	local changed = false;
	local hasSpearwall = weaponsHaveAnySkill(_actor, _weapons, ["actives.spearwall"]);
	local hasRepel = weaponsHaveAnySkill(_actor, _weapons, ["actives.repel"]);

	foreach (w in _weapons)
	{
		if (!isBagWeaponUnequipped(w)) continue;
		local id = w.getID();
		if (id.find("pike") != null || id.find("pitchfork") != null)
		{
			hasRepel = true;
		}
		else if (id.find("firelance") == null)
		{
			hasSpearwall = true;
		}
	}

	if (hasSpearwall)
	{
		changed = addPerkIfMissing(_actor, "perk.wpr_stand_your_ground", "scripts/skills/perks/perk_wpr_stand_your_ground") || changed;
	}
	if (hasRepel)
	{
		changed = addPerkIfMissing(_actor, "perk.wpr_control_the_engagement", "scripts/skills/perks/perk_wpr_control_the_engagement") || changed;
	}
	if (!hasSpearwall && !hasRepel)
	{
		changed = addPerkIfMissing(_actor, "perk.rf_through_the_gaps", "scripts/skills/perks/perk_rf_through_the_gaps") || changed;
	}

	return changed;
}

local function applySwordMasteryReplacements( _actor, _weapons )
{
	local changed = false;
	changed = addPerkIfMissing(_actor, "perk.rf_tempo", "scripts/skills/perks/perk_rf_tempo") || changed;

	local hasFollowThrough = weaponsHaveAnySkill(_actor, _weapons, ["actives.split", "actives.split_axe", "actives.swing", "actives.rf_cleaving_split", "actives.rf_cleaving_swing"]);
	local hasGash = weaponsHaveAnySkill(_actor, _weapons, ["actives.gash"]);

	foreach (w in _weapons)
	{
		if (!isBagWeaponUnequipped(w)) continue;
		local id = w.getID();
		if (id.find("greatsword") != null || id.find("longsword") != null || id.find("warbrand") != null || id.find("kriegsmesser") != null || id.find("two_handed_falchion") != null) hasFollowThrough = true;
		if (id.find("shamshir") != null || id.find("scimitar") != null || id.find("saif") != null) hasGash = true;
	}

	if (hasFollowThrough)
	{
		changed = addPerkIfMissing(_actor, "perk.wpr_follow_through", "scripts/skills/perks/perk_wpr_follow_through") || changed;
	}
	if (hasGash)
	{
		changed = addPerkIfMissing(_actor, "perk.crippling_strikes", "scripts/skills/perks/perk_crippling_strikes") || changed;
	}

	return changed;
}

local function applyThrowingMasteryReplacements( _actor, _weapons )
{
	local changed = false;
	local hasThrowSpear = false;
	local hasOtherThrow = false;

	foreach (w in _weapons)
	{
		if (weaponHasAnySkillID(_actor, w, ["actives.throw_spear"]) || w.getID().find("throwing_spear") != null)
		{
			hasThrowSpear = true;
		}
		else
		{
			hasOtherThrow = true;
		}
	}

	if (hasThrowSpear)
	{
		changed = addPerkIfMissing(_actor, "perk.rf_dismantle", "scripts/skills/perks/perk_rf_dismantle") || changed;
	}
	if (hasOtherThrow || !hasThrowSpear)
	{
		changed = addPerkIfMissing(_actor, "perk.wpr_catch", "scripts/skills/perks/perk_wpr_catch") || changed;
	}

	return changed;
}

::WeaponPerkRework.addMasteryReplacementsForWeapon <- function( _entity, _weapon )
{
	if (::MSU.isNull(_entity) || ::MSU.isNull(_weapon)) return false;

	local weapons = [_weapon];

	if (_weapon.isWeaponType(::Const.Items.WeaponType.Axe))
	{
		return applyAxeMasteryReplacements(_entity, weapons);
	}
	else if (_weapon.isWeaponType(::Const.Items.WeaponType.Bow))
	{
		return applyBowMasteryReplacements(_entity);
	}
	else if (_weapon.isWeaponType(::Const.Items.WeaponType.Cleaver))
	{
		return applyCleaverMasteryReplacements(_entity, weapons);
	}
	else if (_weapon.isWeaponType(::Const.Items.WeaponType.Crossbow) || _weapon.isWeaponType(::Const.Items.WeaponType.Firearm))
	{
		return applyCrossbowMasteryReplacements(_entity, weapons);
	}
	else if (_weapon.isWeaponType(::Const.Items.WeaponType.Dagger))
	{
		return applyDaggerMasteryReplacements(_entity, weapons);
	}
	else if (_weapon.isWeaponType(::Const.Items.WeaponType.Flail))
	{
		return applyFlailMasteryReplacements(_entity, weapons);
	}
	else if (_weapon.isWeaponType(::Const.Items.WeaponType.Hammer))
	{
		return applyHammerMasteryReplacements(_entity, weapons);
	}
	else if (_weapon.isWeaponType(::Const.Items.WeaponType.Mace))
	{
		return applyMaceMasteryReplacements(_entity);
	}
	else if (_weapon.isWeaponType(::Const.Items.WeaponType.Polearm))
	{
		return applyPolearmMasteryReplacements(_entity, weapons);
	}
	else if (_weapon.isWeaponType(::Const.Items.WeaponType.Spear))
	{
		return applySpearMasteryReplacements(_entity, weapons);
	}
	else if (_weapon.isWeaponType(::Const.Items.WeaponType.Sword))
	{
		return applySwordMasteryReplacements(_entity, weapons);
	}
	else if (_weapon.isWeaponType(::Const.Items.WeaponType.Throwing))
	{
		return applyThrowingMasteryReplacements(_entity, weapons);
	}

	return false;
}

::WeaponPerkRework.migrateEnemyPerks <- function( _actor )
{
	if (::MSU.isNull(_actor) || _actor.isPlayerControlled() || ::isKindOf(_actor, "player")) return;

	local skills = _actor.getSkills();
	if (::MSU.isNull(skills)) return;

	local changed = false;

	// 1. Replace any remaining deleted weapon masteries
	if (skills.hasSkill("perk.mastery.axe"))
	{
		skills.removeByID("perk.mastery.axe");
		applyAxeMasteryReplacements(_actor, collectCarriedWeapons(_actor, ::Const.Items.WeaponType.Axe));
		changed = true;
	}
	if (skills.hasSkill("perk.mastery.bow"))
	{
		skills.removeByID("perk.mastery.bow");
		applyBowMasteryReplacements(_actor);
		changed = true;
	}
	if (skills.hasSkill("perk.mastery.cleaver"))
	{
		skills.removeByID("perk.mastery.cleaver");
		applyCleaverMasteryReplacements(_actor, collectCarriedWeapons(_actor, ::Const.Items.WeaponType.Cleaver));
		changed = true;
	}
	if (skills.hasSkill("perk.mastery.crossbow"))
	{
		skills.removeByID("perk.mastery.crossbow");
		local xbowWeapons = collectCarriedWeapons(_actor, ::Const.Items.WeaponType.Crossbow | ::Const.Items.WeaponType.Firearm);
		applyCrossbowMasteryReplacements(_actor, xbowWeapons);
		changed = true;
	}
	if (skills.hasSkill("perk.mastery.dagger"))
	{
		skills.removeByID("perk.mastery.dagger");
		applyDaggerMasteryReplacements(_actor, collectCarriedWeapons(_actor, ::Const.Items.WeaponType.Dagger));
		changed = true;
	}
	if (skills.hasSkill("perk.mastery.hammer"))
	{
		skills.removeByID("perk.mastery.hammer");
		applyHammerMasteryReplacements(_actor, collectCarriedWeapons(_actor, ::Const.Items.WeaponType.Hammer));
		changed = true;
	}
	if (skills.hasSkill("perk.mastery.mace"))
	{
		skills.removeByID("perk.mastery.mace");
		applyMaceMasteryReplacements(_actor);
		changed = true;
	}
	if (skills.hasSkill("perk.mastery.polearm"))
	{
		skills.removeByID("perk.mastery.polearm");
		applyPolearmMasteryReplacements(_actor, collectCarriedWeapons(_actor, ::Const.Items.WeaponType.Polearm));
		changed = true;
	}
	if (skills.hasSkill("perk.mastery.spear"))
	{
		skills.removeByID("perk.mastery.spear");
		applySpearMasteryReplacements(_actor, collectCarriedWeapons(_actor, ::Const.Items.WeaponType.Spear));
		changed = true;
	}
	if (skills.hasSkill("perk.mastery.sword"))
	{
		skills.removeByID("perk.mastery.sword");
		applySwordMasteryReplacements(_actor, collectCarriedWeapons(_actor, ::Const.Items.WeaponType.Sword));
		changed = true;
	}
	if (skills.hasSkill("perk.mastery.throwing"))
	{
		skills.removeByID("perk.mastery.throwing");
		applyThrowingMasteryReplacements(_actor, collectCarriedWeapons(_actor, ::Const.Items.WeaponType.Throwing));
		changed = true;
	}

	// 2. Flail Mastery (still an active perk): grant Hurricane of Steel if carrying a 2H Thresh flail
	if (skills.hasSkill("perk.mastery.flail"))
	{
		local flails = collectCarriedWeapons(_actor, ::Const.Items.WeaponType.Flail);
		if (weaponsHaveAnySkill(_actor, flails, ["actives.thresh"]))
		{
			changed = addPerkIfMissing(_actor, "perk.wpr_hurricane_of_steel", "scripts/skills/perks/perk_wpr_hurricane_of_steel") || changed;
		}
	}

	// 3. Replace deleted non-mastery weapon perks
	if (skills.hasSkill("perk.rf_opportunist"))
	{
		skills.removeByID("perk.rf_opportunist");
		addPerkIfMissing(_actor, "perk.wpr_catch", "scripts/skills/perks/perk_wpr_catch");
		changed = true;
	}
	if (skills.hasSkill("perk.rf_king_of_all_weapons"))
	{
		skills.removeByID("perk.rf_king_of_all_weapons");
		addPerkIfMissing(_actor, "perk.rf_through_the_gaps", "scripts/skills/perks/perk_rf_through_the_gaps");
		changed = true;
	}

	// 4. Split-perk migration: Breakthrough (perk.rf_deep_impact) lost Pummel to Hammer Mastery.
	//    Always restore Hammer Mastery, and remove Breakthrough if the actor has no Shatter (1H hammers).
	if (skills.hasSkill("perk.rf_deep_impact"))
	{
		changed = addPerkIfMissing(_actor, "perk.wpr_hammer_mastery", "scripts/skills/perks/perk_wpr_hammer_mastery") || changed;

		local hammers = collectCarriedWeapons(_actor, ::Const.Items.WeaponType.Hammer);
		local hasShatter = weaponsHaveAnySkill(_actor, hammers, ["actives.shatter"]);
		if (!hasShatter)
		{
			foreach (w in hammers)
			{
				if (isBagWeaponUnequipped(w) && w.isItemType(::Const.Items.ItemType.TwoHanded) && w.isAoE())
				{
					hasShatter = true;
					break;
				}
			}
		}

		if (!hasShatter)
		{
			skills.removeByID("perk.rf_deep_impact");
			changed = true;
		}
	}

	// 5. Split-perk migration: Shockwave (perk.rf_concussive_strikes) is now 2H non-reach Mace/Hammer/Flail only.
	//    On 1H Mace enemies (e.g. Knight, Bandit Marauder, 1H Zombie Hero), replace dead Shockwave with
	//    Concussive Strikes (or Bone Breaker if they already have Concussive Strikes).
	if (skills.hasSkill("perk.rf_concussive_strikes"))
	{
		local shockwaveWeapons = collectCarriedWeapons(_actor, ::Const.Items.WeaponType.Mace | ::Const.Items.WeaponType.Hammer | ::Const.Items.WeaponType.Flail);
		local hasValid2HShockwaveWeapon = false;
		foreach (w in shockwaveWeapons)
		{
			if (w.isItemType(::Const.Items.ItemType.TwoHanded) && w.getRangeMax() <= 1)
			{
				hasValid2HShockwaveWeapon = true;
				break;
			}
		}

		if (!hasValid2HShockwaveWeapon && shockwaveWeapons.len() > 0)
		{
			skills.removeByID("perk.rf_concussive_strikes");
			if (!skills.hasSkill("perk.wpr_concussive_strikes"))
			{
				addPerkIfMissing(_actor, "perk.wpr_concussive_strikes", "scripts/skills/perks/perk_wpr_concussive_strikes");
			}
			else
			{
				addPerkIfMissing(_actor, "perk.rf_bone_breaker", "scripts/skills/perks/perk_rf_bone_breaker");
			}
			changed = true;
		}
	}

	if (changed)
	{
		skills.update();
	}
}

// Replace Hardened's addMasteryOfWeapon so NPCs calling addMasteryOfEquippedWeapon
// directly receive our reworked ability perks instead of legacy weapon masteries.
::Reforged.Skills.addMasteryOfWeapon = function( _entity, _weapon )
{
	::WeaponPerkRework.addMasteryReplacementsForWeapon(_entity, _weapon);
}

// Run post-spawn migration on every non-player actor across Vanilla, Reforged, and Hardened
::WeaponPerkRework.HooksMod.hook("scripts/entity/tactical/tactical_entity_manager", function(q)
{
	q.RF_onSpawn = @(__original) function( _actor )
	{
		local alreadySpawned = !::MSU.isNull(_actor) && _actor.getFlags().has("RF_HasOnSpawnBeenCalled");
		__original(_actor);
		if (!alreadySpawned && !::MSU.isNull(_actor) && !_actor.isPlayerControlled() && !::isKindOf(_actor, "player"))
		{
			::WeaponPerkRework.migrateEnemyPerks(_actor);
		}
	}
});

// Fix Hardened's typo in cultist.nut (`scripts/skills/perks/rf_perk_sanguinary` -> `perk_rf_sanguinary`)
::WeaponPerkRework.HooksMod.hook("scripts/entity/tactical/humans/cultist", function(q)
{
	q.onSpawned = @() function()
	{
		local weapon = this.getMainhandItem();
		if (weapon != null)
		{
			if (weapon.isWeaponType(::Const.Items.WeaponType.Cleaver))
			{
				this.getSkills().add(::new("scripts/skills/perks/perk_rf_sanguinary"));
			}
			else if (weapon.isWeaponType(::Const.Items.WeaponType.Dagger))
			{
				this.getSkills().add(::new("scripts/skills/perks/perk_rf_between_the_ribs"));
			}
			else if (weapon.isWeaponType(::Const.Items.WeaponType.Flail))
			{
				this.getSkills().add(::new("scripts/skills/perks/perk_rf_flail_spinner"));
			}
		}
	}
});
