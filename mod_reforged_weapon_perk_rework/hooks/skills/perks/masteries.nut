// =========================================================================================
// Legacy Weapon Mastery Safety
// =========================================================================================
// Enemy perks are migrated to our reworked perks in hooks/entity/tactical/enemy_perks.nut.
// As an additional safety net:
//   - Sets HD_FatigueCostMult = 1.0 on the 11 removed weapon masteries (Flail Mastery is now
//     a player perk handled in flail.nut).
//   - Silences onEquip on axe/bow/crossbow masteries so enemies that add them during onInit
//     before onSpawned migration do not leave stray active skills (like Arrow to the Knee on
//     Nomad Archers) attached to their weapons.
// =========================================================================================

local masteryScripts = [
	"scripts/skills/perks/perk_mastery_axe",
	"scripts/skills/perks/perk_mastery_bow",
	"scripts/skills/perks/perk_mastery_cleaver",
	"scripts/skills/perks/perk_mastery_crossbow",
	"scripts/skills/perks/perk_mastery_dagger",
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

// Prevent legacy masteries added in onInit() from attaching active skills before migration
foreach (script in [
	"scripts/skills/perks/perk_mastery_axe",
	"scripts/skills/perks/perk_mastery_bow",
	"scripts/skills/perks/perk_mastery_crossbow"
])
{
	::WeaponPerkRework.HooksMod.hook(script, function(q)
	{
		q.onEquip = @() function( _item ) {}
	});
}

// In Hardened, Bow and Mace masteries accidentally gated non-fatigue effects inside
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
