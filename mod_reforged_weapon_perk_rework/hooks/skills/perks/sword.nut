// =========================================================================================
// Sword Perks Rework (pg.rf_sword)
// =========================================================================================
//   - Tempo (perk.rf_tempo, T4):
//       * -20% Fatigue cost for explicit single-target Sword abilities (Slash, Overhead Strike,
//         Lunge, Sword Thrust, Lightbringer) and Passing Step
//       * Unlock Passing Step (Hardened)
//       * +10% Initiative per tile moved during your turn until start of next turn (Hardened)
//       * Attacking an enemy whose turn already started lowers their Initiative by a stacking
//         15% (up to 90%) until their next turn (Disrupted Flow)
//   - En Garde (perk.rf_en_garde, T7):
//       * -20% Fatigue cost for Riposte
//       * +10 Melee Skill while it is not your turn (also fixes Hardened's inverted check)
//       * Riposte is no longer removed when hit or counter-attacking (Hardened)
//       * Recover 1 AP whenever an enemy misses a Melee Attack against you (Hardened)
// =========================================================================================

::WeaponPerkRework.HooksMod.hook("scripts/skills/perks/perk_rf_tempo", function(q)
{
	q.m.WPR_FatigueCostMult <- 0.8;

	q.create = @(__original) function()
	{
		__original();
		this.m.Order = ::Const.SkillOrder.Any;
	}

	q.onRemoved = @(__original) function()
	{
		__original();
		if (!this.m.IsSerialized) return;
		local actor = this.getContainer().getActor();
		local equippedItem = actor.getMainhandItem();
		if (equippedItem != null)
		{
			actor.getItems().unequip(equippedItem);
			actor.getItems().equip(equippedItem);
		}
	}

	q.onAfterUpdate = @(__original) function( _properties )
	{
		__original(_properties);

		foreach (skill in this.getContainer().getAllSkillsOfType(::Const.SkillType.Active))
		{
			switch (skill.getID())
			{
				case "actives.slash":
				case "actives.overhead_strike":
				case "actives.lunge":
				case "actives.skewer":
				case "actives.perforate":
				case "actives.rf_sword_thrust":
				case "actives.slash_lightning":
				case "actives.rf_passing_step":
					skill.m.FatigueCostMult *= this.m.WPR_FatigueCostMult;
					break;
			}
		}
	}

	q.onTargetHit = @(__original) function( _skill, _targetEntity, _bodyPart, _damageInflictedHitpoints, _damageInflictedArmor )
	{
		__original(_skill, _targetEntity, _bodyPart, _damageInflictedHitpoints, _damageInflictedArmor);

		if (this.WPR_isSkillValidForDisruption(_skill, _targetEntity))
		{
			_targetEntity.getSkills().add(::new("scripts/skills/effects/hd_disrupted_flow_effect"));
		}
	}

	q.onTargetMissed = @(__original) function( _skill, _targetEntity )
	{
		__original(_skill, _targetEntity);

		if (this.WPR_isSkillValidForDisruption(_skill, _targetEntity))
		{
			_targetEntity.getSkills().add(::new("scripts/skills/effects/hd_disrupted_flow_effect"));
		}
	}

	q.onGetHitFactors = @(__original) function( _skill, _targetTile, _tooltip )
	{
		__original(_skill, _targetTile, _tooltip);

		if (_targetTile.IsOccupiedByActor && this.WPR_isSkillValidForDisruption(_skill, _targetTile.getEntity()))
		{
			_tooltip.push({
				icon = "ui/icons/initiative.png",
				text = this.m.Name,
			});
		}
	}

	q.WPR_isSwordActiveSkill <- function( _skill )
	{
		if (_skill == null || !_skill.isActive()) return false;

		local skillItem = _skill.getItem();
		if (::MSU.isNull(skillItem)) return false;
		if (!skillItem.isItemType(::Const.Items.ItemType.Weapon)) return false;
		if (!skillItem.isWeaponType(::Const.Items.WeaponType.Sword)) return false;

		return true;
	}

	q.WPR_isSkillValidForDisruption <- function( _skill, _target )
	{
		if (!this.isEnabled()) return false;
		if (!this.WPR_isSwordActiveSkill(_skill)) return false;
		if (!_skill.isAttack()) return false;
		if (!this.WPR_isEnemyValidForDisruption(_target)) return false;

		return true;
	}

	q.WPR_isEnemyValidForDisruption <- function( _enemy )
	{
		if (::MSU.isNull(_enemy) || !_enemy.isAlive() || _enemy.isDying()) return false;
		if (_enemy.isAlliedWith(this.getContainer().getActor())) return false;

		return _enemy.isTurnStarted();
	}
});

::WeaponPerkRework.HooksMod.hook("scripts/skills/perks/perk_rf_en_garde", function(q)
{
	q.m.WPR_FatigueCostMult <- 0.8;

	q.create = @(__original) function()
	{
		__original();
		this.m.Order = ::Const.SkillOrder.Any;
	}

	// Fix Hardened 1.27.x's inverted isActiveEntity() check and match Hardened 1.28.0's
	// isPlacedOnMap() guard so +10 Melee Skill applies in combat while it is NOT your turn.
	q.onUpdate = @() function( _properties )
	{
		local actor = this.getContainer().getActor();
		if (actor.isPlacedOnMap() && this.isEnabled() && !actor.isActiveEntity())
		{
			_properties.MeleeSkill += this.m.MeleeSkillModifier;
		}
	}

	q.onAfterUpdate = @(__original) function( _properties )
	{
		__original(_properties);

		foreach (skill in this.getContainer().getAllSkillsOfType(::Const.SkillType.Active))
		{
			if (skill.getID() == "actives.riposte")
			{
				skill.m.FatigueCostMult *= this.m.WPR_FatigueCostMult;
			}
		}
	}
});
