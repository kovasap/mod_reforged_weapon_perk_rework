// =========================================================================================
// Baseline Weapon Skill Adjustments
// =========================================================================================
// Mastery effects that do not neatly fit either of a weapon's 2 thematic perks are added to
// the weapon skills by default:
//   - Axe: Round Swing +5% Hitchance (-10% instead of -15%)
//   - Flail: Lash & Hail ignore shield defense bonuses (but not Shieldwall)
//   - Flail: Pound 50% chance to stun on head hits
//   - Sword: Split & Swing +10% Hitchance (0% instead of -10%)
//   - Sword: Gash 50% lower injury threshold (0.50 instead of 0.66)
// =========================================================================================

local function getActorPropertiesSafe( _skill )
{
	local container = _skill.getContainer();
	if (::MSU.isNull(container)) return null;
	local actor = container.getActor();
	if (::MSU.isNull(actor)) return null;
	return actor.getCurrentProperties();
}

::WeaponPerkRework.HooksMod.hook("scripts/skills/actives/round_swing", function(q)
{
	q.getTooltip = @(__original) function()
	{
		local p = getActorPropertiesSafe(this);
		if (p == null) return __original();

		local oldSpecialized = p.IsSpecializedInAxes;
		p.IsSpecializedInAxes = true;
		local ret = __original();
		p.IsSpecializedInAxes = oldSpecialized;
		return ret;
	}

	q.onAnySkillUsed = @(__original) function( _skill, _targetEntity, _properties )
	{
		local p = getActorPropertiesSafe(this);
		if (p == null)
		{
			__original(_skill, _targetEntity, _properties);
			return;
		}

		local oldSpecialized = p.IsSpecializedInAxes;
		p.IsSpecializedInAxes = true;
		__original(_skill, _targetEntity, _properties);
		p.IsSpecializedInAxes = oldSpecialized;
	}
});

foreach (script in ["scripts/skills/actives/split", "scripts/skills/actives/swing"])
{
	::WeaponPerkRework.HooksMod.hook(script, function(q)
	{
		q.getTooltip = @(__original) function()
		{
			local p = getActorPropertiesSafe(this);
			if (p == null) return __original();

			local oldSpecialized = p.IsSpecializedInSwords;
			p.IsSpecializedInSwords = true;
			local ret = __original();
			p.IsSpecializedInSwords = oldSpecialized;
			return ret;
		}

		q.onAnySkillUsed = @(__original) function( _skill, _targetEntity, _properties )
		{
			local p = getActorPropertiesSafe(this);
			if (p == null)
			{
				__original(_skill, _targetEntity, _properties);
				return;
			}

			local oldSpecialized = p.IsSpecializedInSwords;
			p.IsSpecializedInSwords = true;
			__original(_skill, _targetEntity, _properties);
			p.IsSpecializedInSwords = oldSpecialized;
		}
	});
}

::WeaponPerkRework.HooksMod.hook("scripts/skills/actives/gash_skill", function(q)
{
	q.getTooltip = @(__original) function()
	{
		local p = getActorPropertiesSafe(this);
		if (p == null) return __original();

		local oldSpecialized = p.IsSpecializedInSwords;
		p.IsSpecializedInSwords = true;
		local ret = __original();
		p.IsSpecializedInSwords = oldSpecialized;
		return ret;
	}

	q.onBeforeTargetHit = @(__original) function( _skill, _targetEntity, _hitInfo )
	{
		local p = getActorPropertiesSafe(this);
		if (p == null)
		{
			__original(_skill, _targetEntity, _hitInfo);
			return;
		}

		local oldSpecialized = p.IsSpecializedInSwords;
		p.IsSpecializedInSwords = true;
		__original(_skill, _targetEntity, _hitInfo);
		p.IsSpecializedInSwords = oldSpecialized;
	}
});

::WeaponPerkRework.HooksMod.hook("scripts/skills/actives/pound", function(q)
{
	q.m.HD_HeadshotStunChance = 50;
});

foreach (script in ["scripts/skills/actives/lash_skill", "scripts/skills/actives/hail_skill"])
{
	::WeaponPerkRework.HooksMod.hook(script, function(q)
	{
		q.create = @(__original) function()
		{
			__original();
			this.m.IsShieldRelevant = false;
		}

		q.getTooltip = @(__original) function()
		{
			local p = getActorPropertiesSafe(this);
			if (p == null) return __original();

			local oldSpecialized = p.IsSpecializedInFlails;
			p.IsSpecializedInFlails = true;
			local ret = __original();
			p.IsSpecializedInFlails = oldSpecialized;
			return ret;
		}

		q.onAfterUpdate = @(__original) function( _properties )
		{
			__original(_properties);
			this.m.IsShieldRelevant = false;
		}
	});
}
