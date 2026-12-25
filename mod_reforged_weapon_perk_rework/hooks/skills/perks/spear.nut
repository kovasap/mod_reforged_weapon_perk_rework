// =========================================================================================
// Spear Perks Rework (pg.rf_spear)
// =========================================================================================
//   - Stand Your Ground (perk.wpr_stand_your_ground, T1): in scripts/skills/perks/
//   - Through the Gaps (perk.rf_through_the_gaps, T5):
//       * -75% Fatigue cost for Thrust and Prong
//       * Attacks against armored targets always target the body part with the lowest armor
//         (no headshot Critical Damage) (Hardened)
//       * Reach Advantage grants an additional +15% Melee Skill
// =========================================================================================

::WeaponPerkRework.HooksMod.hook("scripts/skills/perks/perk_rf_through_the_gaps", function(q)
{
	q.m.WPR_FatigueCostMult <- 0.25;

	q.create = @(__original) function()
	{
		__original();
		this.m.Order = ::Const.SkillOrder.Any;
	}

	q.onUpdate = @(__original) function( _properties )
	{
		__original(_properties);

		local actor = this.getContainer().getActor();
		if (actor.isDisarmed()) return;

		local weapon = actor.getMainhandItem();
		if (weapon == null || !weapon.isItemType(::Const.Items.ItemType.MeleeWeapon) || !weapon.isWeaponType(::Const.Items.WeaponType.Spear)) return;

		_properties.ReachAdvantageMult += (::Reforged.Reach.ReachAdvantageMult - 1.0);
	}

	q.onAfterUpdate = @(__original) function( _properties )
	{
		__original(_properties);

		foreach (skill in this.getContainer().getAllSkillsOfType(::Const.SkillType.Active))
		{
			local id = skill.getID();
			if (id == "actives.thrust" || id == "actives.prong")
			{
				skill.m.FatigueCostMult *= this.m.WPR_FatigueCostMult;
			}
		}
	}
});
