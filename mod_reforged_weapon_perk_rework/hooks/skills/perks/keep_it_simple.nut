// =========================================================================================
// Keep it Simple Rework (perk.hd_keep_it_simple)
// =========================================================================================
// Grants -15% Fatigue cost and +5% Hitchance for all abilities from a weapon type that you
// have no perks for.
// Replaces both Hardened's original flat stat modifier and Balanced Backgrounds' rework.
// =========================================================================================

::WeaponPerkRework.HooksMod.hook("scripts/skills/perks/perk_hd_keep_it_simple", function(q)
{
	q.m.WPR_FatigueCostMult <- 0.85;
	q.m.WPR_HitChanceBonus <- 5;

	q.create = @(__original) function()
	{
		__original();
		this.m.Order = ::Const.SkillOrder.Any;
	}

	// Clear Hardened's flat +10 MAtk/RAtk, -5 MDef/RDef
	q.onUpdate = @() function( _properties )
	{
	}

	q.onAfterUpdate = @() function( _properties )
	{
		if (this.m.WPR_FatigueCostMult == 1.0) return;

		foreach (skill in this.getContainer().getAllSkillsOfType(::Const.SkillType.Active))
		{
			if (this.WPR_isSkillEligible(skill))
			{
				skill.m.FatigueCostMult *= this.m.WPR_FatigueCostMult;
			}
		}
	}

	q.onAnySkillUsed = @() function( _skill, _targetEntity, _properties )
	{
		if (_skill == null || !_skill.isAttack()) return;
		if (!this.WPR_isSkillEligible(_skill)) return;

		_properties.MeleeSkill += this.m.WPR_HitChanceBonus;
		_properties.RangedSkill += this.m.WPR_HitChanceBonus;
	}

	q.onGetHitFactors = @() function( _skill, _targetTile, _tooltip )
	{
		if (_skill == null || !_skill.isAttack()) return;
		if (_targetTile == null || !_targetTile.IsOccupiedByActor) return;
		if (!this.WPR_isSkillEligible(_skill)) return;

		_tooltip.push({
			icon = "ui/tooltips/positive.png",
			text = ::MSU.Text.colorizeValue(this.m.WPR_HitChanceBonus, {AddSign = true, AddPercent = true}) + " " + this.getName(),
		});
	}

	// Returns true if _skill uses a Weapon item whose weapon type(s) have NO unlocked weapon perks
	// and is not already discounted by a specific-weapon-skill fatigue perk (like Crippling Strikes).
	q.WPR_isSkillEligible <- function( _skill )
	{
		if (_skill == null || !_skill.isActive()) return false;

		local item = _skill.getItem();
		if (::MSU.isNull(item) && _skill.m.IsWeaponSkill)
		{
			local actor = this.getContainer().getActor();
			if (!::MSU.isNull(actor))
			{
				item = actor.getMainhandItem();
			}
		}

		if (::MSU.isNull(item)) return false;
		if (!item.isItemType(::Const.Items.ItemType.Weapon)) return false;

		if (this.WPR_hasAnyPerkForWeapon(item)) return false;
		if (this.WPR_hasSpecificWeaponSkillFatiguePerk(_skill, item)) return false;

		return true;
	}

	// Checks non-weapon-group perks that reduce Fatigue costs for specific weapon skills
	// (does not trigger on general Fatigue-reducing perks like Brawny, Finesse, or Savage Strength).
	q.WPR_hasSpecificWeaponSkillFatiguePerk <- function( _skill, _item )
	{
		local container = this.getContainer();
		if (::MSU.isNull(container)) return false;

		local id = _skill.getID();

		// Crippling Strikes discounts Gash and Gouge
		if ((id == "actives.gash" || id == "actives.rf_gouge") && container.hasSkill("perk.crippling_strikes"))
		{
			return true;
		}

		// Fencer discounts Fencing Sword skills
		if (_item.isItemType(::Const.Items.ItemType.RF_Fencing) && container.hasSkill("perk.rf_fencer"))
		{
			return true;
		}

		// Swordmaster weapon-specific fatigue perks
		if (_item.isWeaponType(::Const.Items.WeaponType.Sword) && (container.hasSkill("perk.rf_swordmaster_blade_dancer") || container.hasSkill("perk.rf_swordmaster_reaper")))
		{
			return true;
		}

		return false;
	}

	q.WPR_hasAnyPerkForWeapon <- function( _item )
	{
		local container = this.getContainer();
		if (::MSU.isNull(container)) return false;

		foreach (weaponTypeName, weaponType in ::Const.Items.WeaponType)
		{
			if (!_item.isWeaponType(weaponType)) continue;

			local groupName = weaponTypeName == "Firearm" ? "crossbow" : weaponTypeName.tolower();

			// Check legacy weapon mastery perk if present (e.g. from origins/other mods)
			if (container.hasSkill("perk.mastery." + groupName)) return true;

			local pg = ::DynamicPerks.PerkGroups.findById("pg.rf_" + groupName);
			if (pg == null) continue;

			foreach (row in pg.getTree())
			{
				foreach (perkID in row)
				{
					if (container.hasSkill(perkID)) return true;
				}
			}
		}

		return false;
	}
});
