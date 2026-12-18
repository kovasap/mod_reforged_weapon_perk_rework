// =========================================================================================
// Cleaver Perks Rework (pg.rf_cleaver)
// =========================================================================================
//   - Perk 1 (T2): Mauler (perk.rf_mauler) — Finishing Off Weakened Enemies
//       * Once per round during your turn, moving next to an injured enemy recovers 3 AP
//       * Deal +50% Critical Damage hitting an Unarmed character in the Body (from Mastery)
//   - Perk 2 (T6): Sanguinary (perk.rf_sanguinary) — Bleeding & Disarming
//       * Non-AoE Cleaver attacks that inflict Bleeding inflict 5 additional stacks
//       * Disarm gains +10% Hitchance (from Cleaver Mastery)
// =========================================================================================

::WeaponPerkRework.HooksMod.hook("scripts/skills/perks/perk_rf_mauler", function(q)
{
	q.m.CriticalDamagePct <- 0.5;

	q.onAnySkillUsed = @(__original) function( _skill, _targetEntity, _properties )
	{
		__original(_skill, _targetEntity, _properties);

		if (this.WPR_isCleaverSkillValid(_skill) && this.WPR_isUnarmedTargetValid(_targetEntity))
		{
			_properties.DamageAgainstMult[::Const.BodyPart.Body] += this.m.CriticalDamagePct;
		}
	}

	q.onGetHitFactors = @(__original) function( _skill, _targetTile, _tooltip )
	{
		__original(_skill, _targetTile, _tooltip);

		if (!_targetTile.IsOccupiedByActor) return;

		if (this.WPR_isCleaverSkillValid(_skill) && this.WPR_isUnarmedTargetValid(_targetTile.getEntity()))
		{
			_tooltip.push({
				icon = this.getIconColored(),
				text = this.getName(),
			});
		}
	}

	q.WPR_isCleaverSkillValid <- function( _skill )
	{
		if (_skill == null || !_skill.isActive()) return false;

		local skillItem = _skill.getItem();
		if (::MSU.isNull(skillItem)) return false;
		if (!skillItem.isItemType(::Const.Items.ItemType.Weapon)) return false;
		if (!skillItem.isWeaponType(::Const.Items.WeaponType.Cleaver)) return false;

		return true;
	}

	q.WPR_isUnarmedTargetValid <- function( _target )
	{
		if (::MSU.isNull(_target)) return false;
		return _target.HD_isUnarmed();
	}
});

::WeaponPerkRework.HooksMod.hook("scripts/skills/perks/perk_rf_sanguinary", function(q)
{
	q.onUpdate = @(__original) function( _properties )
	{
		__original(_properties);
		// In Hardened, IsSpecializedInCleavers solely grants Disarm +10% Hitchance
		_properties.IsSpecializedInCleavers = true;
	}
});
