// =========================================================================================
// Can Opener (Shared: Hammer, Polearm — Tier 3)
// =========================================================================================
//   - -20% Fatigue cost for Destroy Armor, Demolish Armor, and Sunder
//   - 50% of the Armor Damage you deal to one body part is also dealt to the other body part
//     (applies to Hammer and Polearm attacks)
// =========================================================================================

this.perk_wpr_can_opener <- ::inherit("scripts/skills/skill", {
	m = {
		FatigueCostMult = 0.8,
		ArmorDamageSpreadPct = 0.5
	},

	function create()
	{
		this.m.ID = "perk.wpr_can_opener";
		this.m.Name = ::Const.Strings.PerkName.WPR_CanOpener;
		this.m.Description = ::Const.Strings.PerkDescription.WPR_CanOpener;
		this.m.Icon = "ui/perks/perk_rf_dismantle.png";
		this.m.Type = ::Const.SkillType.Perk;
		this.m.Order = ::Const.SkillOrder.Any;
	}

	function isArmorDestroyAbility( _skill )
	{
		if (_skill == null || !_skill.isActive()) return false;

		local id = _skill.getID();
		if (id == "actives.crush_armor" || id == "actives.demolish_armor") return true;

		// Halberd's Sunder inherits strike_skill without changing m.ID, so match by ClassName / Name
		if (("ClassName" in _skill) && _skill.ClassName == "rf_halberd_sunder_skill") return true;
		if (_skill.getName() == "Sunder") return true;

		return false;
	}

	function isHammerOrPolearmAttack( _skill )
	{
		if (_skill == null || !_skill.isActive() || !_skill.isAttack()) return false;

		local item = _skill.getItem();
		if (::MSU.isNull(item) || !item.isItemType(::Const.Items.ItemType.Weapon)) return false;

		return item.isWeaponType(::Const.Items.WeaponType.Hammer) || item.isWeaponType(::Const.Items.WeaponType.Polearm);
	}

	function onAfterUpdate( _properties )
	{
		foreach (skill in this.getContainer().getAllSkillsOfType(::Const.SkillType.Active))
		{
			if (this.isArmorDestroyAbility(skill))
			{
				skill.m.FatigueCostMult *= this.m.FatigueCostMult;
			}
		}
	}

	function onTargetHit( _skill, _targetEntity, _bodyPart, _damageInflictedHitpoints, _damageInflictedArmor )
	{
		if (_damageInflictedArmor == 0 || this.m.ArmorDamageSpreadPct == 0) return;
		if (!this.isHammerOrPolearmAttack(_skill)) return;
		if (::MSU.isNull(_targetEntity) || !_targetEntity.isAlive() || _targetEntity.isDying()) return;

		local otherBodyPart = (_bodyPart == ::Const.BodyPart.Head) ? ::Const.BodyPart.Body : ::Const.BodyPart.Head;
		local armorDamageSpread = ::Math.floor(_damageInflictedArmor * this.m.ArmorDamageSpreadPct);
		if (armorDamageSpread <= 0) return;

		local hitInfo = clone ::Const.Tactical.HitInfo;
		hitInfo.DamageArmor = armorDamageSpread;
		hitInfo.BodyPart = otherBodyPart;

		_targetEntity.onDamageReceived(this.getContainer().getActor(), null, hitInfo);
	}
});
