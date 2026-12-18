// =========================================================================================
// Spear Perks Rework (pg.rf_spear)
// =========================================================================================
//   - Perk 1 (T2): Through the Gaps (perk.rf_through_the_gaps) — Precision & Reach Accuracy
//       * Spear attacks always target the body part with the lowest armor (no head crit dmg)
//       * Reach Advantage grants an additional +15% Melee Skill (from Spear Mastery)
//   - Perk 2 (T5): Spear Flurry (perk.rf_king_of_all_weapons) — Endurance & Spearwall
//       * Spear Attacks cost no Fatigue (from Spear Flurry)
//       * Spearwall usable while engaged and no longer disabled when overcome (from Mastery)
// =========================================================================================

::WeaponPerkRework.HooksMod.hook("scripts/skills/perks/perk_rf_through_the_gaps", function(q)
{
	q.onUpdate = @(__original) function( _properties )
	{
		__original(_properties);

		local actor = this.getContainer().getActor();
		if (actor.isDisarmed()) return;

		local weapon = actor.getMainhandItem();
		if (weapon == null || !weapon.isItemType(::Const.Items.ItemType.MeleeWeapon) || !weapon.isWeaponType(::Const.Items.WeaponType.Spear)) return;

		_properties.ReachAdvantageMult += (::Reforged.Reach.ReachAdvantageMult - 1.0);
	}
});

::WeaponPerkRework.HooksMod.hook("scripts/skills/perks/perk_rf_king_of_all_weapons", function(q)
{
	q.onUpdate = @(__original) function( _properties )
	{
		__original(_properties);
		// In Hardened, IsSpecializedInSpears solely upgrades Spearwall (usable in melee &
		// stays active when enemies overcome it).
		_properties.IsSpecializedInSpears = true;

		// Because perk_rf_king_of_all_weapons runs at SkillOrder.VeryLast, also set
		// IsAttackingOnZoneOfControlAlways directly if Spearwall is already active so it
		// takes effect on the very first update tick.
		if (this.getContainer().hasSkill("effects.spearwall"))
		{
			_properties.IsAttackingOnZoneOfControlAlways = true;
		}
	}
});
