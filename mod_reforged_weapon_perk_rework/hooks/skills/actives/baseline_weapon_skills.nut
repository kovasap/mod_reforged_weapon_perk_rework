// =========================================================================================
// Active Weapon Skill Hooks & Built-In Effects
// =========================================================================================
// 1. Built-in (no perk required):
//    - Pound has a 50% chance to apply Stunned on head hits.
// 2. Perk-gated skill integration:
//    - Round Swing: +5% Hitchance when the actor has Hurricane of Steel.
//    - Split & Swing: +10% Hitchance when the actor has Follow Through.
//    - Gash: 50% lower injury threshold when the actor has Crippling Strikes.
//    - Hook & Repel: Control the Engagement morale checks, +20% next-turn damage buff,
//      and guaranteed injury on fall damage.
// =========================================================================================

local function getActorSafe( _skill )
{
	local container = _skill.getContainer();
	if (::MSU.isNull(container)) return null;
	local actor = container.getActor();
	if (::MSU.isNull(actor)) return null;
	return actor;
}

local function getAdjacentAllies( _tile, _faction )
{
	local ret = {};
	if (_tile == null) return ret;

	for (local i = 0; i < 6; i++)
	{
		if (!_tile.hasNextTile(i)) continue;
		local nextTile = _tile.getNextTile(i);
		if (!nextTile.IsOccupiedByActor) continue;
		if (::Math.abs(nextTile.Level - _tile.Level) > 1) continue;

		local entity = nextTile.getEntity();
		if (::MSU.isNull(entity) || !entity.isAlive() || entity.isDying() || entity.isNonCombatant()) continue;

		if (entity.getFaction() == _faction || ::Tactical.Entities.isAllied(_faction, entity.getFaction()))
		{
			ret[entity.getID()] <- entity;
		}
	}
	return ret;
}

local function applyControlTheEngagementMoveEffects( _user, _target, _originTile, _destTile )
{
	if (::MSU.isNull(_user) || ::MSU.isNull(_target) || _originTile == null || _destTile == null) return;
	if (_originTile.ID == _destTile.ID) return;
	if (_user.isAlliedWith(_target)) return;

	local faction = _user.getFaction();
	local alliesBefore = getAdjacentAllies(_originTile, faction);
	local alliesAfter = getAdjacentAllies(_destTile, faction);

	// 1. Positive morale check for friendly characters that the enemy was moved away from
	foreach (allyID, ally in alliesBefore)
	{
		if (allyID in alliesAfter) continue;

		local moraleState = ally.getMoraleState();
		if (moraleState != ::Const.MoraleState.Fleeing && moraleState < ::Const.MoraleState.Confident)
		{
			ally.checkMorale(1, ::Const.Morale.RallyBaseDifficulty, ::Const.MoraleCheckType.Default);
		}
	}

	// 2. +20% next-turn first-attack damage bonus for friendly characters the enemy was moved next to
	if (_target.isAlive() && !_target.isDying())
	{
		foreach (allyID, ally in alliesAfter)
		{
			if (allyID in alliesBefore) continue;

			local eff = ally.getSkills().getSkillByID("effects.wpr_control_opportunity");
			if (eff == null)
			{
				eff = ::new("scripts/skills/effects/wpr_control_opportunity_effect");
				ally.getSkills().add(eff);
			}
			eff.addTarget(_target);
		}
	}
}

// Built-in: Pound has a 50% chance to apply Stunned on head hits
::WeaponPerkRework.HooksMod.hook("scripts/skills/actives/pound", function(q)
{
	q.m.HD_HeadshotStunChance = 50;
});

// Round Swing: +5% Hitchance with Hurricane of Steel
::WeaponPerkRework.HooksMod.hook("scripts/skills/actives/round_swing", function(q)
{
	q.getTooltip = @(__original) function()
	{
		local actor = getActorSafe(this);
		if (actor == null || !actor.getSkills().hasSkill("perk.wpr_hurricane_of_steel")) return __original();

		local p = actor.getCurrentProperties();
		local oldSpecialized = p.IsSpecializedInAxes;
		p.IsSpecializedInAxes = true;
		local ret = __original();
		p.IsSpecializedInAxes = oldSpecialized;
		return ret;
	}

	q.onAnySkillUsed = @(__original) function( _skill, _targetEntity, _properties )
	{
		local actor = getActorSafe(this);
		if (actor == null || !actor.getSkills().hasSkill("perk.wpr_hurricane_of_steel"))
		{
			__original(_skill, _targetEntity, _properties);
			return;
		}

		local p = actor.getCurrentProperties();
		local oldSpecialized = p.IsSpecializedInAxes;
		p.IsSpecializedInAxes = true;
		__original(_skill, _targetEntity, _properties);
		p.IsSpecializedInAxes = oldSpecialized;
	}
});

// Split & Swing: +10% Hitchance with Follow Through
foreach (script in ["scripts/skills/actives/split", "scripts/skills/actives/swing"])
{
	::WeaponPerkRework.HooksMod.hook(script, function(q)
	{
		q.getTooltip = @(__original) function()
		{
			local actor = getActorSafe(this);
			if (actor == null || !actor.getSkills().hasSkill("perk.wpr_follow_through")) return __original();

			local p = actor.getCurrentProperties();
			local oldSpecialized = p.IsSpecializedInSwords;
			p.IsSpecializedInSwords = true;
			local ret = __original();
			p.IsSpecializedInSwords = oldSpecialized;
			return ret;
		}

		q.onAnySkillUsed = @(__original) function( _skill, _targetEntity, _properties )
		{
			local actor = getActorSafe(this);
			if (actor == null || !actor.getSkills().hasSkill("perk.wpr_follow_through"))
			{
				__original(_skill, _targetEntity, _properties);
				return;
			}

			local p = actor.getCurrentProperties();
			local oldSpecialized = p.IsSpecializedInSwords;
			p.IsSpecializedInSwords = true;
			__original(_skill, _targetEntity, _properties);
			p.IsSpecializedInSwords = oldSpecialized;
		}
	});
}

// Gash: 50% lower injury threshold with Crippling Strikes
::WeaponPerkRework.HooksMod.hook("scripts/skills/actives/gash_skill", function(q)
{
	q.getTooltip = @(__original) function()
	{
		local actor = getActorSafe(this);
		if (actor == null || !actor.getSkills().hasSkill("perk.crippling_strikes")) return __original();

		local p = actor.getCurrentProperties();
		local oldSpecialized = p.IsSpecializedInSwords;
		p.IsSpecializedInSwords = true;
		local ret = __original();
		p.IsSpecializedInSwords = oldSpecialized;
		return ret;
	}

	q.onBeforeTargetHit = @(__original) function( _skill, _targetEntity, _hitInfo )
	{
		local actor = getActorSafe(this);
		if (actor == null || !actor.getSkills().hasSkill("perk.crippling_strikes"))
		{
			__original(_skill, _targetEntity, _hitInfo);
			return;
		}

		local p = actor.getCurrentProperties();
		local oldSpecialized = p.IsSpecializedInSwords;
		p.IsSpecializedInSwords = true;
		__original(_skill, _targetEntity, _hitInfo);
		p.IsSpecializedInSwords = oldSpecialized;
	}
});

// Reforged 0.10.0+: Obsidian Dagger's Gash checks IsSpecializedInDaggers instead of IsSpecializedInSwords
if (::IO.enumerateFiles("scripts/skills/actives").find("scripts/skills/actives/rf_obsidian_gash_skill") != null)
{
	::WeaponPerkRework.HooksMod.hook("scripts/skills/actives/rf_obsidian_gash_skill", function(q)
	{
		q.getTooltip = @(__original) function()
		{
			local actor = getActorSafe(this);
			if (actor == null || !actor.getSkills().hasSkill("perk.crippling_strikes")) return __original();

			local p = actor.getCurrentProperties();
			local oldSpecialized = p.IsSpecializedInDaggers;
			p.IsSpecializedInDaggers = true;
			local ret = __original();
			p.IsSpecializedInDaggers = oldSpecialized;
			return ret;
		}

		q.onBeforeTargetHit = @(__original) function( _skill, _targetEntity, _hitInfo )
		{
			local actor = getActorSafe(this);
			if (actor == null || !actor.getSkills().hasSkill("perk.crippling_strikes"))
			{
				__original(_skill, _targetEntity, _hitInfo);
				return;
			}

			local p = actor.getCurrentProperties();
			local oldSpecialized = p.IsSpecializedInDaggers;
			p.IsSpecializedInDaggers = true;
			__original(_skill, _targetEntity, _hitInfo);
			p.IsSpecializedInDaggers = oldSpecialized;
		}
	});
}

// Hook & Repel: Control the Engagement morale checks, +20% next-turn damage, and guaranteed fall injury
::WeaponPerkRework.HooksMod.hook("scripts/skills/actives/hook", function(q)
{
	q.onUse = @(__original) function( _user, _targetTile )
	{
		local hasControl = !::MSU.isNull(_user) && _user.getSkills().hasSkill("perk.wpr_control_the_engagement");
		local target = (hasControl && _targetTile != null && _targetTile.IsOccupiedByActor) ? _targetTile.getEntity() : null;
		local originTile = _targetTile;

		local ret = __original(_user, _targetTile);

		if (hasControl && !::MSU.isNull(target) && target.isPlacedOnMap())
		{
			local destTile = target.getTile();
			if (destTile != null && destTile.ID != originTile.ID)
			{
				applyControlTheEngagementMoveEffects(_user, target, originTile, destTile);
			}
		}

		return ret;
	}
});

::WeaponPerkRework.HooksMod.hook("scripts/skills/actives/repel", function(q)
{
	q.onUse = @(__original) function( _user, _targetTile )
	{
		local hasControl = !::MSU.isNull(_user) && _user.getSkills().hasSkill("perk.wpr_control_the_engagement");
		local target = (hasControl && _targetTile != null && _targetTile.IsOccupiedByActor) ? _targetTile.getEntity() : null;
		local originTile = _targetTile;

		local ret = __original(_user, _targetTile);

		if (hasControl && !::MSU.isNull(target) && target.isPlacedOnMap())
		{
			local destTile = target.getTile();
			if (destTile != null && destTile.ID != originTile.ID)
			{
				applyControlTheEngagementMoveEffects(_user, target, originTile, destTile);
			}
		}

		return ret;
	}
});

// Control the Engagement: fall damage inflicted by Hook or Repel is guaranteed to cause an injury
::WeaponPerkRework.HooksMod.hook("scripts/entity/tactical/actor", function(q)
{
	q.onDamageReceived = @(__original) function( _attacker, _skill, _hitInfo )
	{
		if (!::MSU.isNull(_attacker) && _skill != null && _hitInfo != null && _hitInfo.DamageRegular > 0)
		{
			local id = _skill.getID();
			if ((id == "actives.hook" || id == "actives.repel") && _attacker.getSkills().hasSkill("perk.wpr_control_the_engagement"))
			{
				_hitInfo.Injuries = ::Const.Injury.BluntBody;
				_hitInfo.InjuryThresholdMult = 0.0001;

				local oldMinDamage = ::Const.Combat.InjuryMinDamage;
				::Const.Combat.InjuryMinDamage = 1;
				local ret = __original(_attacker, _skill, _hitInfo);
				::Const.Combat.InjuryMinDamage = oldMinDamage;
				return ret;
			}
		}

		return __original(_attacker, _skill, _hitInfo);
	}
});
