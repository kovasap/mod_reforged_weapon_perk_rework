// =========================================================================================
// Bow Perks Rework (pg.rf_bow)
// =========================================================================================
//   - Perk 1 (T2): Target Practice (perk.rf_target_practice) — Range & Cover Bypass
//       * Bow Ranged Attacks have +1 Range (from Bow Mastery)
//       * 50% less likely to hit Cover (from Target Practice)
//   - Perk 2 (T7): Trick Shooter (perk.rf_trick_shooter) — Special Arrows & Variety
//       * Unlock Arrow to the Knee (from Bow Mastery)
//       * Unlock Flaming Arrow (from Trick Shooter)
//       * +15% Hitchance on Bow Skills not yet used this battle (from Trick Shooter)
// =========================================================================================

::WeaponPerkRework.HooksMod.hook("scripts/skills/perks/perk_rf_target_practice", function(q)
{
	q.m.HD_RangedAttackMaxRangeModifier <- 1;

	q.onAfterUpdate = @(__original) function( _properties )
	{
		__original(_properties);

		foreach (skill in this.getContainer().m.Skills)
		{
			if (this.WPR_isBowRangedAttack(skill))
			{
				skill.m.MaxRange += this.m.HD_RangedAttackMaxRangeModifier;
			}
		}
	}

	q.WPR_isBowRangedAttack <- function( _skill )
	{
		if (_skill == null || !_skill.isActive() || !_skill.isAttack() || !_skill.isRanged()) return false;

		local skillItem = _skill.getItem();
		if (::MSU.isNull(skillItem)) return false;
		if (!skillItem.isItemType(::Const.Items.ItemType.Weapon)) return false;
		if (!skillItem.isWeaponType(::Const.Items.WeaponType.Bow)) return false;

		return true;
	}
});

::WeaponPerkRework.HooksMod.hook("scripts/skills/perks/perk_rf_trick_shooter", function(q)
{
	q.onEquip = @(__original) function( _item )
	{
		__original(_item);

		if (!_item.isItemType(::Const.Items.ItemType.Weapon)) return;
		if (!_item.isItemType(::Const.Items.ItemType.RangedWeapon)) return;
		if (!_item.isWeaponType(::Const.Items.WeaponType.Bow)) return;

		_item.addSkill(::new("scripts/skills/actives/rf_arrow_to_the_knee_skill"));
	}
});
