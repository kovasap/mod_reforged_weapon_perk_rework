// =========================================================================================
// Bow Perks Rework (pg.rf_bow)
// =========================================================================================
//   - Sniper (perk.rf_target_practice, T2):
//       * -20% Fatigue cost for Aimed Shot
//       * Aimed Shot attacks have +1 Range
//       * 50% less likely to hit Cover when you have no clear line of fire (Hardened)
//   - Quick Shot (perk.wpr_quick_shot, T4): implemented in scripts/skills/perks/
//   - Trick Arrows (perk.rf_trick_shooter, T7):
//       * -20% Fatigue cost for Arrow to the Knee and Flaming Arrow
//       * Unlock Arrow to the Knee and Flaming Arrow
//       * All Bow skills not yet used this battle gain +15% Hitchance (Hardened)
// =========================================================================================

::WeaponPerkRework.HooksMod.hook("scripts/skills/perks/perk_rf_target_practice", function(q)
{
	q.m.WPR_FatigueCostMult <- 0.8;
	q.m.WPR_AimedShotMaxRangeAdd <- 1;

	q.create = @(__original) function()
	{
		__original();
		this.m.Order = ::Const.SkillOrder.Any;
	}

	q.onAfterUpdate = @(__original) function( _properties )
	{
		__original(_properties);

		foreach (skill in this.getContainer().getAllSkillsOfType(::Const.SkillType.Active))
		{
			if (skill.getID() == "actives.aimed_shot")
			{
				skill.m.FatigueCostMult *= this.m.WPR_FatigueCostMult;
				skill.m.MaxRange += this.m.WPR_AimedShotMaxRangeAdd;
			}
		}
	}
});

::WeaponPerkRework.HooksMod.hook("scripts/skills/perks/perk_rf_trick_shooter", function(q)
{
	q.m.WPR_FatigueCostMult <- 0.8;

	q.create = @(__original) function()
	{
		__original();
		this.m.Order = ::Const.SkillOrder.Any;
	}

	q.onEquip = @(__original) function( _item )
	{
		__original(_item);

		if (!_item.isItemType(::Const.Items.ItemType.Weapon)) return;
		if (!_item.isItemType(::Const.Items.ItemType.RangedWeapon)) return;
		if (!_item.isWeaponType(::Const.Items.WeaponType.Bow)) return;

		if (!this.getContainer().hasSkill("actives.rf_arrow_to_the_knee"))
		{
			_item.addSkill(::new("scripts/skills/actives/rf_arrow_to_the_knee_skill"));
		}
	}

	q.onRemoved = @(__original) function()
	{
		if (!this.m.IsSerialized) return;
		__original();
	}

	q.onAfterUpdate = @(__original) function( _properties )
	{
		__original(_properties);

		foreach (skill in this.getContainer().getAllSkillsOfType(::Const.SkillType.Active))
		{
			local id = skill.getID();
			if (id == "actives.rf_arrow_to_the_knee" || id == "actives.rf_flaming_arrows")
			{
				skill.m.FatigueCostMult *= this.m.WPR_FatigueCostMult;
			}
		}
	}
});
