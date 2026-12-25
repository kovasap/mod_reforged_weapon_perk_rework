// =========================================================================================
// Perk Definitions Updates
// =========================================================================================
// 1. Adds the universal Tier 4 "Weapon Mastery" perk (perk.wpr_weapon_mastery), reducing
//    Fatigue costs for all weapon skills by 20%.
// 2. Makes Weapon Mastery and Keep it Simple (perk.hd_keep_it_simple) mutually exclusive.
// 3. Updates Weapon Master's prerequisite from 3 unlocked weapon perks to 2.
// =========================================================================================

::Const.Strings.PerkName.WPR_WeaponMastery <- "Weapon Mastery";
::Const.Strings.PerkDescription.WPR_WeaponMastery <- "Weapon Skills cost 20% less Fatigue.";

::DynamicPerks.Perks.addPerks([
	{
		ID = "perk.wpr_weapon_mastery",
		Script = "scripts/skills/perks/perk_wpr_weapon_mastery",
		Name = ::Const.Strings.PerkName.WPR_WeaponMastery,
		Tooltip = ::Const.Strings.PerkDescription.WPR_WeaponMastery,
		Icon = "ui/perks/perk_24.png",
		IconDisabled = "ui/perks/perk_24_sw.png",
		verifyPrerequisites = function( _player, _tooltip )
		{
			if (_player.getSkills().hasSkill("perk.hd_keep_it_simple"))
			{
				_tooltip.push({
					id = 3,
					type = "hint",
					icon = "ui/icons/icon_locked.png",
					text = "Locked because this character has already unlocked Keep it Simple",
				});
				return false;
			}
			return true;
		}
	}
]);

local keepItSimplePerkDef = ::Const.Perks.findById("perk.hd_keep_it_simple");
if (keepItSimplePerkDef != null)
{
	keepItSimplePerkDef.verifyPrerequisites <- function( _player, _tooltip )
	{
		if (_player.getSkills().hasSkill("perk.wpr_weapon_mastery"))
		{
			_tooltip.push({
				id = 3,
				type = "hint",
				icon = "ui/icons/icon_locked.png",
				text = "Locked because this character has already unlocked Weapon Mastery",
			});
			return false;
		}
		return true;
	}
}

::Const.Perks.findById("perk.rf_weapon_master").verifyPrerequisites = function( _player, _tooltip )
{
	local requiredWeaponPerks = 2;
	foreach (pgID in ::DynamicPerks.PerkGroupCategories.findById("pgc.rf_weapon").getGroups())
	{
		if (!_player.getPerkTree().hasPerkGroup(pgID)) continue;

		foreach (row in ::DynamicPerks.PerkGroups.findById(pgID).getTree())
		{
			foreach (perkID in row)
			{
				if (!_player.getSkills().hasSkill(perkID)) continue;
				if (--requiredWeaponPerks <= 0) break;
			}
			if (requiredWeaponPerks <= 0) break;
		}
		if (requiredWeaponPerks <= 0) break;
	}

	if (requiredWeaponPerks > 0)
	{
		_tooltip.push({
			id = 3,
			type = "hint",
			icon = "ui/icons/icon_locked.png",
			text = "Locked until this character has unlocked " + requiredWeaponPerks + " more weapon " + (requiredWeaponPerks == 1 ? "perk" : "perks"),
		});
		return false;
	}

	return true;
}
