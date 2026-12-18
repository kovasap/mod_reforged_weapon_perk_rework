// =========================================================================================
// Dagger Perks Rework (pg.rf_dagger)
// =========================================================================================
//   - Perk 1 (T2): Between the Ribs (perk.rf_between_the_ribs) — Lethal Gang-Up Strikes
//       * Per extra surrounding ally: +10% Damage, +10% Armor Penetration, -10% head chance
//       * Puncture and Deathblow cost -1 AP (from Dagger Mastery)
//   - Perk 2 (T7): Hit and Run (perk.rf_swift_stabs) — Skirmishing & Offhand Utility
//       * 1-tile Dagger Attacks can target enemies 2 tiles away, lunging in and returning on hit
//       * Once per round, first use of offhand item weighing < 10 costs 0 AP (from Mastery)
// =========================================================================================

::WeaponPerkRework.HooksMod.hook("scripts/skills/perks/perk_rf_between_the_ribs", function(q)
{
	q.onUpdate = @(__original) function( _properties )
	{
		__original(_properties);
		// In Hardened, IsSpecializedInDaggers reduces Puncture and Deathblow AP by 1
		// (Hardened's stab.nut cancels the AP reduction on Stab)
		_properties.IsSpecializedInDaggers = true;
	}
});

::WeaponPerkRework.HooksMod.hook("scripts/skills/perks/perk_rf_swift_stabs", function(q)
{
	q.m.WeightThreshold <- 10;
	q.m.IsOffhandSpent <- true;
	q.m.LastExecutedSkillForFree <- false;

	q.onAfterUpdate = @(__original) function( _properties )
	{
		__original(_properties);

		if (this.m.IsOffhandSpent) return;
		if (!this.WPR_isOffhandBonusEnabled()) return;

		local offhand = this.getContainer().getActor().getOffhandItem();
		if (offhand != null && offhand.getWeight() < this.m.WeightThreshold)
		{
			foreach (skill in offhand.getSkills())
			{
				skill.m.ActionPointCost = 0;
			}
		}
	}

	q.onBeforeAnySkillExecuted = @(__original) function( _skill, _targetTile, _targetEntity, _forFree )
	{
		__original(_skill, _targetTile, _targetEntity, _forFree);
		this.m.LastExecutedSkillForFree = _forFree;
	}

	q.onReallyBeforeSkillExecuted = @(__original) function( _skill, _targetTile )
	{
		__original(_skill, _targetTile);

		if (this.m.IsOffhandSpent) return;
		if (this.m.LastExecutedSkillForFree) return;
		if (!this.WPR_isOffhandBonusEnabled()) return;

		if (!::MSU.isNull(_skill.getItem()) && ::MSU.isEqual(_skill.getItem(), this.getContainer().getActor().getOffhandItem()))
		{
			this.m.IsOffhandSpent = true;
		}
	}

	q.onTurnStart = @(__original) function()
	{
		__original();
		this.m.IsOffhandSpent = false;
	}

	q.onCombatFinished = @(__original) function()
	{
		__original();
		this.m.IsOffhandSpent = true;
	}

	q.WPR_isOffhandBonusEnabled <- function()
	{
		local actor = this.getContainer().getActor();
		if (!actor.isActiveEntity()) return false;
		if (actor.isDisarmed()) return false;

		local weapon = actor.getMainhandItem();
		if (weapon == null || !weapon.isWeaponType(::Const.Items.WeaponType.Dagger))
		{
			return false;
		}

		return true;
	}
});
