// =========================================================================================
// Weapon Mastery Ambitions Compatibility
// =========================================================================================
// Updates weapon_mastery_ambition, hammer_mastery_ambition, and ranged_mastery_ambition so
// they work cleanly without perk.mastery.* in player perk trees.
// =========================================================================================

local function countUnlockedWeaponPerks( _bro )
{
	local count = 0;
	local skills = _bro.getSkills();
	foreach (pgID in ::DynamicPerks.PerkGroupCategories.findById("pgc.rf_weapon").getGroups())
	{
		local pg = ::DynamicPerks.PerkGroups.findById(pgID);
		if (pg == null) continue;

		foreach (row in pg.getTree())
		{
			foreach (perkID in row)
			{
				local skill = skills.getSkillByID(perkID);
				if (skill != null && skill.isSerialized())
				{
					count++;
				}
			}
		}
	}
	return count;
}

local function hasPerkInGroup( _bro, _pgID )
{
	local pg = ::DynamicPerks.PerkGroups.findById(_pgID);
	if (pg == null) return false;

	local skills = _bro.getSkills();
	foreach (row in pg.getTree())
	{
		foreach (perkID in row)
		{
			local skill = skills.getSkillByID(perkID);
			if (skill != null && skill.isSerialized())
			{
				return true;
			}
		}
	}
	return false;
}

local function hasWeaponMasteryForAmbition( _bro )
{
	local wprMastery = _bro.getSkills().getSkillByID("perk.wpr_weapon_mastery");
	if (wprMastery != null && wprMastery.isSerialized()) return true;
	return countUnlockedWeaponPerks(_bro) >= 2;
}

::WeaponPerkRework.HooksMod.hook("scripts/ambitions/ambitions/weapon_mastery_ambition", function(q)
{
	q.create = @(__original) function()
	{
		__original();
		this.m.UIText = "Have men with Weapon Mastery or at least 2 weapon perks each";
		this.m.TooltipText = "Have 5 of your men with Weapon Mastery or at least 2 weapon perks each, no matter which ones.";
	}

	q.getBrosWithMastery = @() function()
	{
		local count = 0;
		foreach (bro in ::World.getPlayerRoster().getAll())
		{
			if (hasWeaponMasteryForAmbition(bro))
			{
				count++;
			}
		}
		return count;
	}

	q.onPrepareVariables = @() function( _vars )
	{
		local brothers = clone ::World.getPlayerRoster().getAll();
		local candidates = [];
		local not_candidates = [];

		if (brothers.len() > 2)
		{
			for (local i = 0; i < brothers.len(); i++)
			{
				if (brothers[i].getSkills().hasSkill("trait.player"))
				{
					brothers.remove(i);
					break;
				}
			}
		}

		foreach (bro in brothers)
		{
			if (hasWeaponMasteryForAmbition(bro))
			{
				candidates.push(bro);
			}
			else
			{
				not_candidates.push(bro);
			}
		}

		if (candidates.len() == 0)
		{
			candidates = brothers;
		}
		if (not_candidates.len() == 0)
		{
			not_candidates = brothers;
		}

		_vars.push([
			"weaponbrother",
			candidates[::Math.rand(0, candidates.len() - 1)].getName()
		]);
		_vars.push([
			"notweaponbrother",
			not_candidates[::Math.rand(0, not_candidates.len() - 1)].getName()
		]);
	}
});

::WeaponPerkRework.HooksMod.hook("scripts/ambitions/ambitions/hammer_mastery_ambition", function(q)
{
	q.create = @(__original) function()
	{
		__original();
		this.m.UIText = "Have men with a hammer perk";
		this.m.TooltipText = "Have 2 men with a hammer perk.";
	}

	q.getBrosWithMastery = @() function()
	{
		local count = 0;
		foreach (bro in ::World.getPlayerRoster().getAll())
		{
			if (hasPerkInGroup(bro, "pg.rf_hammer"))
			{
				count++;
			}
		}
		return count;
	}

	q.onPrepareVariables = @() function( _vars )
	{
		local brothers = clone ::World.getPlayerRoster().getAll();
		local candidates = [];
		local not_candidates = [];

		if (brothers.len() > 2)
		{
			for (local i = 0; i < brothers.len(); i++)
			{
				if (brothers[i].getSkills().hasSkill("trait.player"))
				{
					brothers.remove(i);
					break;
				}
			}
		}

		foreach (bro in brothers)
		{
			if (hasPerkInGroup(bro, "pg.rf_hammer"))
			{
				candidates.push(bro);
			}
			else
			{
				not_candidates.push(bro);
			}
		}

		if (candidates.len() == 0)
		{
			candidates = brothers;
		}
		if (not_candidates.len() == 0)
		{
			not_candidates = brothers;
		}

		_vars.push([
			"hammerbrother",
			candidates[::Math.rand(0, candidates.len() - 1)].getName()
		]);
		_vars.push([
			"nothammerbrother",
			not_candidates[::Math.rand(0, not_candidates.len() - 1)].getName()
		]);
	}
});

::WeaponPerkRework.HooksMod.hook("scripts/ambitions/ambitions/ranged_mastery_ambition", function(q)
{
	q.create = @(__original) function()
	{
		__original();
		this.m.UIText = "Have men with a bow or crossbow perk";
		this.m.TooltipText = "Have 3 men with a bow or crossbow perk.";
	}

	q.getBrosWithMastery = @() function()
	{
		local count = 0;
		foreach (bro in ::World.getPlayerRoster().getAll())
		{
			if (hasPerkInGroup(bro, "pg.rf_bow") || hasPerkInGroup(bro, "pg.rf_crossbow"))
			{
				count++;
			}
		}
		return count;
	}
});
