// =========================================================================================
// Polearm Perks Rework (pg.rf_polearm)
// =========================================================================================
//   - Perk 1 (T2): Long Reach (perk.rf_long_reach) — Reach Control & Disruption
//       * Surround targetable enemies at 2 tiles while not your turn (also fixes Hardened's
//         inverted isActiveEntity() check)
//       * Hook and Repel gain +15% Hitchance (from Polearm Mastery)
//   - Perk 2 (T7): Leverage (perk.rf_leverage) — Formation Synergy (Adjacent Allies)
//       * First Polearm Attack each turn costs -1 AP per adjacent ally
//       * Gain Bolster: 1/round positive Morale Check for adjacent allies (from Mastery)
// =========================================================================================

::WeaponPerkRework.HooksMod.hook("scripts/skills/perks/perk_rf_long_reach", function(q)
{
	q.m.DisplacementHitChanceModifier <- 15;

	// Fix Hardened's inverted `if (!actor.isActiveEntity())` bug so Long Reach is active
	// while it is NOT your turn, matching its tooltip and Hardened's inline comment.
	q.isEnabled = @() function()
	{
		local actor = this.getContainer().getActor();
		if (actor.isActiveEntity()) return false;
		if (actor.getCurrentProperties().IsStunned) return false;
		if (actor.getMoraleState() == ::Const.MoraleState.Fleeing) return false;

		if (this.m.RequiredWeaponType == null) return true;
		if (actor.isDisarmed()) return false;

		local weapon = actor.getMainhandItem();
		return weapon != null && weapon.isWeaponType(this.m.RequiredWeaponType);
	}

	q.onAnySkillUsed = @(__original) function( _skill, _targetEntity, _properties )
	{
		__original(_skill, _targetEntity, _properties);
		if (this.WPR_isValidDisplacementSkill(_skill))
		{
			_properties.MeleeSkill += this.m.DisplacementHitChanceModifier;
		}
	}

	q.onGetHitFactors = @(__original) function( _skill, _targetTile, _tooltip )
	{
		__original(_skill, _targetTile, _tooltip);
		if (this.WPR_isValidDisplacementSkill(_skill))
		{
			_tooltip.push({
				icon = "ui/tooltips/positive.png",
				text = ::MSU.Text.colorPositive(this.m.DisplacementHitChanceModifier + "% ") + this.getName(),
			});
		}
	}

	q.onQueryTooltip = @(__original) function( _skill, _tooltip )
	{
		__original(_skill, _tooltip);
		if (this.WPR_isValidDisplacementSkill(_skill))
		{
			_tooltip.push({
				id = 100,
				type = "text",
				icon = "ui/icons/hitchance.png",
				text = "Has " + ::MSU.Text.colorizeValue(this.m.DisplacementHitChanceModifier, {AddSign = true, AddPercent = true}) + ::Reforged.Mod.Tooltips.parseString(" [chance to hit|Concept.Hitchance]"),
			});
		}
	}

	q.WPR_isValidDisplacementSkill <- function( _skill )
	{
		if (_skill == null || !_skill.isActive()) return false;
		if (_skill.getID() != "actives.hook" && _skill.getID() != "actives.repel") return false;

		local skillItem = _skill.getItem();
		if (::MSU.isNull(skillItem)) return false;
		if (!skillItem.isItemType(::Const.Items.ItemType.Weapon)) return false;
		if (!skillItem.isWeaponType(::Const.Items.WeaponType.Polearm)) return false;

		return true;
	}
});

::WeaponPerkRework.HooksMod.hook("scripts/skills/perks/perk_rf_leverage", function(q)
{
	q.onAdded = @(__original) function()
	{
		__original();
		this.getContainer().add(::Reforged.new("scripts/skills/perks/perk_rf_bolster", function(o)
		{
			o.m.IsSerialized = false;
			o.m.IsRefundable = false;
		}));
	}

	q.onRemoved = @(__original) function()
	{
		__original();
		this.getContainer().removeByStackByID("perk.rf_bolster", false);
	}
});
