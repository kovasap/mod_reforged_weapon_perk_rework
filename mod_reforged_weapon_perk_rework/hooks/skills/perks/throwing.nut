// =========================================================================================
// Throwable Perks Rework (pg.rf_throwing)
// =========================================================================================
//   - Perk 1 (T2): Toolbox (perk.rf_hybridization) — Utility, Debuffs & Free Swap
//       * +1 Bag Slot (does not work if you have Weapon Master)
//       * Once per round, after using a Throwable Attack, swapping any item is a free action
//         (from Throwable Mastery)
//       * Piercing / Cutting / Blunt Throwable debuffs & Throwing Spear 2x Shield Damage
//   - Perk 2 (T5): Opportunist (perk.rf_opportunist) — Mobile Skirmisher & Opening Burst
//       * First Throwable Attack each round deals +30% Damage (from Throwable Mastery)
//       * After moving 3 tiles during your turn, Throwable Attacks cost -5 AP
//       * Moving costs -2 Fatigue
// =========================================================================================

::WeaponPerkRework.HooksMod.hook("scripts/skills/perks/perk_rf_hybridization", function(q)
{
	q.m.GainedQuickSwitchThisRound <- false;
	q.m.HasQuickSwitch <- false;

	q.create = @(__original) function()
	{
		__original();
		this.m.Icon = "ui/perks/perk_hd_toolbox.png";
		this.m.Description = "Every tool has its use.";
	}

	q.isHidden = @() function()
	{
		return !this.m.HasQuickSwitch;
	}

	q.getTooltip = @() function()
	{
		local ret = this.skill.getTooltip();

		if (this.m.HasQuickSwitch)
		{
			ret.push({
				id = 10,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Reforged.Mod.Tooltips.parseString("Swapping any item is a free action this [round|Concept.Round]"),
			});
		}

		return ret;
	}

	q.onNewRound = @(__original) function()
	{
		__original();
		this.m.GainedQuickSwitchThisRound = false;
		this.m.HasQuickSwitch = false;
	}

	q.onCombatFinished = @(__original) function()
	{
		__original();
		this.m.GainedQuickSwitchThisRound = false;
		this.m.HasQuickSwitch = false;
	}

	q.getItemActionCost = @() function( _items )
	{
		if (!this.m.HasQuickSwitch) return null;

		local involvedItems = 0;
		foreach (item in _items)
		{
			if (item != null) involvedItems++;
		}
		if (involvedItems > 2) return null;

		return 0;
	}

	q.onPayForItemAction = @() function( _skill, _items )
	{
		if (_skill == this) this.m.HasQuickSwitch = false;
	}

	q.onReallyBeforeSkillExecuted = @(__original) function( _skill, _targetTile )
	{
		__original(_skill, _targetTile);
		if (!_skill.isActive() || !this.isSkillValid(_skill)) return;

		if (!this.m.GainedQuickSwitchThisRound)
		{
			this.m.GainedQuickSwitchThisRound = true;
			this.m.HasQuickSwitch = true;
		}
	}
});

::WeaponPerkRework.HooksMod.hook("scripts/skills/perks/perk_rf_opportunist", function(q)
{
	q.m.DamageTotalMult <- 1.3;
	q.m.SkillCounter <- null;

	q.onAnySkillUsed = @(__original) function( _skill, _targetEntity, _properties )
	{
		__original(_skill, _targetEntity, _properties);
		if (!_skill.isActive() || !this.isSkillValid(_skill)) return;

		if (this.m.SkillCounter != ::Hardened.Temp.RootSkillCounter) return;

		_properties.DamageTotalMult *= this.m.DamageTotalMult;
	}

	q.onReallyBeforeSkillExecuted = @(__original) function( _skill, _targetTile )
	{
		__original(_skill, _targetTile);
		if (!_skill.isActive() || !this.isSkillValid(_skill)) return;

		if (this.m.SkillCounter == null && ::Const.SkillCounter == ::Hardened.Temp.RootSkillCounter)
		{
			this.m.SkillCounter = ::Hardened.Temp.RootSkillCounter;
		}
	}

	q.onTurnStart = @(__original) function()
	{
		__original();
		this.m.SkillCounter = null;
	}

	q.onCombatFinished = @(__original) function()
	{
		__original();
		this.m.SkillCounter = null;
	}
});
