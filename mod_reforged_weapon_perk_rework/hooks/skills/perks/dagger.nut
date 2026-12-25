// =========================================================================================
// Dagger Perks Rework (pg.rf_dagger)
// =========================================================================================
//   - Fight Dirty (perk.rf_between_the_ribs, T2):
//       * Per surrounding character (except the first): +10% Damage, +10% Armor Penetration,
//         -10% chance to hit the head (Hardened)
//       * Once per round, the first use of your offhand item weighing < 10 costs 0 AP
//   - Going in for the Kill (perk.wpr_going_in_for_the_kill, T4): in scripts/skills/perks/
//   - Hit and Run (perk.rf_swift_stabs, T7):
//       * -20% Fatigue cost for Stab
//       * 1-tile Dagger attacks target up to 2 tiles away, lunge in and return on hit (Hardened)
// =========================================================================================

::WeaponPerkRework.HooksMod.hook("scripts/skills/perks/perk_rf_between_the_ribs", function(q)
{
	q.m.WPR_OffhandFreeThreshold <- 10;
	q.m.WPR_IsOffhandFreeAvailable <- true;

	q.onNewRound = @(__original) function()
	{
		__original();
		this.m.WPR_IsOffhandFreeAvailable = true;
	}

	q.onCombatStarted = @(__original) function()
	{
		__original();
		this.m.WPR_IsOffhandFreeAvailable = true;
	}

	q.onCombatFinished = @(__original) function()
	{
		__original();
		this.m.WPR_IsOffhandFreeAvailable = true;
	}

	q.onAfterUpdate = @(__original) function( _properties )
	{
		__original(_properties);

		if (!this.m.WPR_IsOffhandFreeAvailable) return;

		local actor = this.getContainer().getActor();
		local mainhand = actor.getMainhandItem();
		if (mainhand == null || actor.isDisarmed() || !mainhand.isWeaponType(::Const.Items.WeaponType.Dagger)) return;

		local offhand = actor.getOffhandItem();
		if (offhand == null || offhand.getStaminaModifier() * -1 >= this.m.WPR_OffhandFreeThreshold) return;

		foreach (skill in offhand.getSkills())
		{
			if (skill.isActive())
			{
				skill.m.ActionPointCost = 0;
			}
		}
	}

	q.onAnySkillExecuted = @(__original) function( _skill, _targetTile, _targetEntity, _forFree )
	{
		__original(_skill, _targetTile, _targetEntity, _forFree);

		if (!this.m.WPR_IsOffhandFreeAvailable || _skill == null) return;

		local actor = this.getContainer().getActor();
		local mainhand = actor.getMainhandItem();
		if (mainhand == null || actor.isDisarmed() || !mainhand.isWeaponType(::Const.Items.WeaponType.Dagger)) return;

		local offhand = actor.getOffhandItem();
		if (offhand != null && _skill.getItem() == offhand && offhand.getStaminaModifier() * -1 < this.m.WPR_OffhandFreeThreshold)
		{
			this.m.WPR_IsOffhandFreeAvailable = false;
		}
	}
});

::WeaponPerkRework.HooksMod.hook("scripts/skills/perks/perk_rf_swift_stabs", function(q)
{
	q.m.WPR_FatigueCostMult <- 0.8;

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
			if (skill.getID() == "actives.stab")
			{
				skill.m.FatigueCostMult *= this.m.WPR_FatigueCostMult;
			}
		}
	}
});
