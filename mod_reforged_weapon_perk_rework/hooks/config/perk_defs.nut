// =========================================================================================
// Perk Definitions Updates
// =========================================================================================
// With 2 perks per weapon category instead of 3, Weapon Master requires 2 unlocked weapon
// perks instead of 3 (equivalent to completing one weapon's perks, or taking 1 perk each
// from two weapons).
// =========================================================================================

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
