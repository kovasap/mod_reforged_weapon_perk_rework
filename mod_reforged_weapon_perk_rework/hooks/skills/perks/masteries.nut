// =========================================================================================
// Weapon Mastery Fatigue Removal & Enemy Mastery Safety
// =========================================================================================
// All 12 weapon masteries are removed from player weapon perk groups, and the 20% fatigue
// cost reduction is removed from the entire game. Enemies that directly add perk_mastery_*
// still work without crashing and without receiving the 20% fatigue discount.
// =========================================================================================

local masteryScripts = [
	"scripts/skills/perks/perk_mastery_axe",
	"scripts/skills/perks/perk_mastery_bow",
	"scripts/skills/perks/perk_mastery_cleaver",
	"scripts/skills/perks/perk_mastery_crossbow",
	"scripts/skills/perks/perk_mastery_dagger",
	"scripts/skills/perks/perk_mastery_flail",
	"scripts/skills/perks/perk_mastery_hammer",
	"scripts/skills/perks/perk_mastery_mace",
	"scripts/skills/perks/perk_mastery_polearm",
	"scripts/skills/perks/perk_mastery_spear",
	"scripts/skills/perks/perk_mastery_sword",
	"scripts/skills/perks/perk_mastery_throwing"
];

foreach (script in masteryScripts)
{
	::WeaponPerkRework.HooksMod.hook(script, function(q)
	{
		q.m.HD_FatigueCostMult = 1.0;
	});
}

// In Hardened, Bow/Flail/Mace masteries accidentally gated non-fatigue effects inside
// `if (this.m.HD_FatigueCostMult != 1.0)`. Restore those non-fatigue effects when
// HD_FatigueCostMult == 1.0 so enemies spawning with these masteries behave consistently.

::WeaponPerkRework.HooksMod.hook("scripts/skills/perks/perk_mastery_bow", function(q)
{
	q.onAfterUpdate = @(__original) function( _properties )
	{
		__original(_properties);
		if (this.m.HD_FatigueCostMult == 1.0)
		{
			foreach (skill in this.getContainer().m.Skills)
			{
				if (this.isSkillValid(skill) && skill.isAttack() && skill.isRanged())
				{
					skill.m.MaxRange += this.m.HD_RangedAttackMaxRangeModifier;
				}
			}
		}
	}
});

::WeaponPerkRework.HooksMod.hook("scripts/skills/perks/perk_mastery_flail", function(q)
{
	q.onAfterUpdate = @(__original) function( _properties )
	{
		__original(_properties);
		if (this.m.HD_FatigueCostMult == 1.0)
		{
			foreach (skill in this.getContainer().m.Skills)
			{
				if (this.isSkillValid(skill) && skill.getID() == "actives.pound")
				{
					skill.m.HD_HeadshotStunChance += this.m.HD_HeadshotStunChanceAdd;
				}
			}
		}
	}
});

::WeaponPerkRework.HooksMod.hook("scripts/skills/perks/perk_mastery_mace", function(q)
{
	q.onAfterUpdate = @(__original) function( _properties )
	{
		__original(_properties);
		if (this.m.HD_FatigueCostMult == 1.0)
		{
			foreach (skill in this.getContainer().m.Skills)
			{
				if (skill.getID() == "actives.strike_down")
				{
					skill.m.HD_StunDuration += 1;
				}
			}
		}
	}
});
