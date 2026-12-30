// =========================================================================================
// Professional Rework (perk.rf_professional)
// =========================================================================================
// Replaces Reforged/Hardened's random 2-weapon-perk grant with a weapon-flexibility perk:
//   - Removes all tier requirements for weapon perks (all groups in pgc.rf_weapon).
//   - Reduces Experience gained by 10% (XPGainMult *= 0.9).
//   - Refunds 1 perk point upon reaching Level 11 (or immediately if picked at Level 11+).
//   - Cannot be refunded (prevents Potion of Oblivion perk-point duplication).
// =========================================================================================

::WeaponPerkRework.isWeaponPerk <- function( _perkID )
{
	local weaponCategory = ::DynamicPerks.PerkGroupCategories.findById("pgc.rf_weapon");
	if (weaponCategory == null) return false;

	local perkDef = ::Const.Perks.findById(_perkID);
	if (perkDef == null || !("PerkGroupIDs" in perkDef)) return false;

	local weaponGroups = weaponCategory.getGroups();
	foreach (pgID in perkDef.PerkGroupIDs)
	{
		if (weaponGroups.find(pgID) != null)
		{
			return true;
		}
	}

	return false;
}

::WeaponPerkRework.HooksMod.hook("scripts/skills/perks/perk_rf_professional", function(q)
{
	q.m.XPGainMult = 0.9;
	q.m.WPR_RefundLevel <- 11;

	q.create = @(__original) function()
	{
		__original();
		this.m.IsRefundable = false;
	}

	q.onUpdate = @() function( _properties )
	{
		_properties.XPGainMult *= this.m.XPGainMult;
	}

	// Overwrite Reforged's random 2-weapon-perk grant; refund 1 perk point if taken at Level 11+
	q.onAdded = @() function()
	{
		local actor = this.getContainer().getActor();
		if (::MSU.isNull(actor)) return;

		if (actor.getFlags().has("RF_ProfessionalPerkGroupID"))
		{
			actor.getFlags().remove("RF_ProfessionalPerkGroupID");
		}

		if (this.m.IsNew && ::MSU.isKindOf(actor, "player") && actor.getLevel() >= this.m.WPR_RefundLevel)
		{
			actor.m.PerkPoints += 1;
		}
	}

	q.onRemoved = @() function()
	{
		local actor = this.getContainer().getActor();
		if (!::MSU.isNull(actor) && actor.getFlags().has("RF_ProfessionalPerkGroupID"))
		{
			actor.getFlags().remove("RF_ProfessionalPerkGroupID");
		}
	}

	q.onUpdateLevel = @() function()
	{
		local actor = this.getContainer().getActor();
		if (!::MSU.isNull(actor) && ::MSU.isKindOf(actor, "player") && actor.getLevel() == this.m.WPR_RefundLevel)
		{
			actor.m.PerkPoints += 1;
		}
	}
});

::WeaponPerkRework.HooksMod.hook(::DynamicPerks.Class.PerkTree, function(q)
{
	q.getPerkTier = @(__original) function( _id )
	{
		if (_id in this.m.PerkLookupMap)
		{
			local actor = this.getActor();
			if (!::MSU.isNull(actor) && actor.getSkills().hasSkill("perk.rf_professional") && ::WeaponPerkRework.isWeaponPerk(_id))
			{
				return 1;
			}
		}

		return __original(_id);
	}

	q.toUIData = @(__original) function()
	{
		local ret = __original();
		local actor = this.getActor();
		if (!::MSU.isNull(actor) && actor.getSkills().hasSkill("perk.rf_professional"))
		{
			foreach (row in ret)
			{
				foreach (perk in row)
				{
					if (::WeaponPerkRework.isWeaponPerk(perk.ID))
					{
						perk.Row = 0;
					}
				}
			}
		}

		return ret;
	}
});
