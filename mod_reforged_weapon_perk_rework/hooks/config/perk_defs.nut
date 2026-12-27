// =========================================================================================
// Perk Definitions Updates
// =========================================================================================
// 1. Registers all 11 new ability-based weapon perks (`perk.wpr_*`).
// 2. Updates names/icons of reused Reforged/Hardened perks to match the rework.
// 3. Updates Weapon Master's prerequisite to require 2 other unlocked weapon perks
//    (counting unique perk IDs so shared cross-weapon perks are never double-counted).
// =========================================================================================

::Const.Strings.PerkName.WPR_Disarming <- "Disarming";
::Const.Strings.PerkDescription.WPR_Disarming <- "Master disarming foes with whips and bearded axes.";

::Const.Strings.PerkName.WPR_HurricaneOfSteel <- "Hurricane of Steel";
::Const.Strings.PerkDescription.WPR_HurricaneOfSteel <- "Turn 360-degree sweeping attacks into a controlled storm of steel.";

::Const.Strings.PerkName.WPR_FollowThrough <- "Follow Through";
::Const.Strings.PerkDescription.WPR_FollowThrough <- "Carry full force through wide lines and arcs of enemies.";

::Const.Strings.PerkName.WPR_CanOpener <- "Can Opener";
::Const.Strings.PerkDescription.WPR_CanOpener <- "Pry apart even the heaviest armor with relentless blows.";

::Const.Strings.PerkName.WPR_ControlTheEngagement <- "Control the Engagement";
::Const.Strings.PerkDescription.WPR_ControlTheEngagement <- "Dictate battlefield positioning with hooks and repels.";

::Const.Strings.PerkName.WPR_QuickShot <- "Quick Shot";
::Const.Strings.PerkDescription.WPR_QuickShot <- "Loose arrows in rapid succession.";

::Const.Strings.PerkName.WPR_GoingInForTheKill <- "Going in for the Kill";
::Const.Strings.PerkDescription.WPR_GoingInForTheKill <- "Strike swiftly at exposed vitals to finish weakened foes.";

::Const.Strings.PerkName.WPR_HammerMastery <- "Hammer Mastery";
::Const.Strings.PerkDescription.WPR_HammerMastery <- "Wield hammers with crushing momentum and control.";

::Const.Strings.PerkName.WPR_ConcussiveStrikes <- "Concussive Strikes";
::Const.Strings.PerkDescription.WPR_ConcussiveStrikes <- "Deliver bone-rattling mace stuns.";

::Const.Strings.PerkName.WPR_StandYourGround <- "Stand Your Ground";
::Const.Strings.PerkDescription.WPR_StandYourGround <- "Hold the line behind an unbroken wall of spears.";

::Const.Strings.PerkName.WPR_Catch <- "Catch!";
::Const.Strings.PerkDescription.WPR_Catch <- "Skirmish nimbly and unleash devastating throwing attacks.";

::DynamicPerks.Perks.addPerks([
	{
		ID = "perk.wpr_disarming",
		Script = "scripts/skills/perks/perk_wpr_disarming",
		Name = ::Const.Strings.PerkName.WPR_Disarming,
		Tooltip = ::Const.Strings.PerkDescription.WPR_Disarming,
		Icon = "ui/perks/perk_wpr_disarming.png",
		IconDisabled = "ui/perks/perk_wpr_disarming_sw.png",
	},
	{
		ID = "perk.wpr_hurricane_of_steel",
		Script = "scripts/skills/perks/perk_wpr_hurricane_of_steel",
		Name = ::Const.Strings.PerkName.WPR_HurricaneOfSteel,
		Tooltip = ::Const.Strings.PerkDescription.WPR_HurricaneOfSteel,
		Icon = "ui/perks/perk_wpr_hurricane_of_steel.png",
		IconDisabled = "ui/perks/perk_wpr_hurricane_of_steel_sw.png",
	},
	{
		ID = "perk.wpr_follow_through",
		Script = "scripts/skills/perks/perk_wpr_follow_through",
		Name = ::Const.Strings.PerkName.WPR_FollowThrough,
		Tooltip = ::Const.Strings.PerkDescription.WPR_FollowThrough,
		Icon = "ui/perks/perk_devastating_strikes.png",
		IconDisabled = "ui/perks/perk_devastating_strikes_sw.png",
	},
	{
		ID = "perk.wpr_can_opener",
		Script = "scripts/skills/perks/perk_wpr_can_opener",
		Name = ::Const.Strings.PerkName.WPR_CanOpener,
		Tooltip = ::Const.Strings.PerkDescription.WPR_CanOpener,
		Icon = "ui/perks/perk_wpr_can_opener.png",
		IconDisabled = "ui/perks/perk_wpr_can_opener_sw.png",
	},
	{
		ID = "perk.wpr_control_the_engagement",
		Script = "scripts/skills/perks/perk_wpr_control_the_engagement",
		Name = ::Const.Strings.PerkName.WPR_ControlTheEngagement,
		Tooltip = ::Const.Strings.PerkDescription.WPR_ControlTheEngagement,
		Icon = "ui/perks/perk_wpr_control_the_engagement.png",
		IconDisabled = "ui/perks/perk_wpr_control_the_engagement_sw.png",
	},
	{
		ID = "perk.wpr_quick_shot",
		Script = "scripts/skills/perks/perk_wpr_quick_shot",
		Name = ::Const.Strings.PerkName.WPR_QuickShot,
		Tooltip = ::Const.Strings.PerkDescription.WPR_QuickShot,
		Icon = "ui/perks/perk_rf_hip_shooter.png",
		IconDisabled = "ui/perks/perk_rf_hip_shooter_sw.png",
	},
	{
		ID = "perk.wpr_going_in_for_the_kill",
		Script = "scripts/skills/perks/perk_wpr_going_in_for_the_kill",
		Name = ::Const.Strings.PerkName.WPR_GoingInForTheKill,
		Tooltip = ::Const.Strings.PerkDescription.WPR_GoingInForTheKill,
		Icon = "ui/perks/perk_wpr_going_in_for_the_kill.png",
		IconDisabled = "ui/perks/perk_wpr_going_in_for_the_kill_sw.png",
	},
	{
		ID = "perk.wpr_hammer_mastery",
		Script = "scripts/skills/perks/perk_wpr_hammer_mastery",
		Name = ::Const.Strings.PerkName.WPR_HammerMastery,
		Tooltip = ::Const.Strings.PerkDescription.WPR_HammerMastery,
		Icon = "ui/perks/perk_rf_dent_armor.png",
		IconDisabled = "ui/perks/perk_rf_dent_armor_sw.png",
	},
	{
		ID = "perk.wpr_concussive_strikes",
		Script = "scripts/skills/perks/perk_wpr_concussive_strikes",
		Name = ::Const.Strings.PerkName.WPR_ConcussiveStrikes,
		Tooltip = ::Const.Strings.PerkDescription.WPR_ConcussiveStrikes,
		Icon = "ui/perks/perk_rf_bear_down.png",
		IconDisabled = "ui/perks/perk_rf_bear_down_sw.png",
	},
	{
		ID = "perk.wpr_stand_your_ground",
		Script = "scripts/skills/perks/perk_wpr_stand_your_ground",
		Name = ::Const.Strings.PerkName.WPR_StandYourGround,
		Tooltip = ::Const.Strings.PerkDescription.WPR_StandYourGround,
		Icon = "ui/perks/perk_wpr_stand_your_ground.png",
		IconDisabled = "ui/perks/perk_wpr_stand_your_ground_sw.png",
	},
	{
		ID = "perk.wpr_catch",
		Script = "scripts/skills/perks/perk_wpr_catch",
		Name = ::Const.Strings.PerkName.WPR_Catch,
		Tooltip = ::Const.Strings.PerkDescription.WPR_Catch,
		Icon = "ui/perks/perk_rf_opportunist.png",
		IconDisabled = "ui/perks/perk_rf_opportunist_sw.png",
	}
]);

// Rename reused perks to match the reworked ability-based design
::Const.Strings.PerkName.RF_Dismantle = "Shield Breaker";
::Const.Perks.findById("perk.rf_dismantle").Name = ::Const.Strings.PerkName.RF_Dismantle;

::Const.Strings.PerkName.RF_TargetPractice = "Sniper";
::Const.Perks.findById("perk.rf_target_practice").Name = ::Const.Strings.PerkName.RF_TargetPractice;

::Const.Strings.PerkName.RF_TrickShooter = "Trick Arrows";
::Const.Perks.findById("perk.rf_trick_shooter").Name = ::Const.Strings.PerkName.RF_TrickShooter;

::Const.Strings.PerkName.RF_Mauler = "Finisher";
::Const.Perks.findById("perk.rf_mauler").Name = ::Const.Strings.PerkName.RF_Mauler;

::Const.Strings.PerkName.RF_BetweenTheRibs = "Fight Dirty";
::Const.Perks.findById("perk.rf_between_the_ribs").Name = ::Const.Strings.PerkName.RF_BetweenTheRibs;

// Give Flail Mastery the unused From all Sides icon so every player perk has distinct art
local flailMasteryDef = ::Const.Perks.findById("perk.mastery.flail");
if (flailMasteryDef != null)
{
	flailMasteryDef.Icon = "ui/perks/perk_rf_from_all_sides.png";
	flailMasteryDef.IconDisabled = "ui/perks/perk_rf_from_all_sides_sw.png";
}

// Weapon Master requires 2 other unlocked weapon perks (counting unique perk IDs)
::Const.Perks.findById("perk.rf_weapon_master").verifyPrerequisites = function( _player, _tooltip )
{
	local requiredWeaponPerks = 2;
	local counted = {};

	foreach (pgID in ::DynamicPerks.PerkGroupCategories.findById("pgc.rf_weapon").getGroups())
	{
		if (!_player.getPerkTree().hasPerkGroup(pgID)) continue;

		foreach (row in ::DynamicPerks.PerkGroups.findById(pgID).getTree())
		{
			foreach (perkID in row)
			{
				if (perkID in counted) continue;
				if (!_player.getSkills().hasSkill(perkID)) continue;

				counted[perkID] <- true;
				if (--requiredWeaponPerks <= 0) break;
			}
			if (requiredWeaponPerks <= 0) break;
		}
		if (requiredWeaponPerks <= 0) break;
	}

	if (requiredWeaponPerks > 0)
	{
		_tooltip.push({
			id = 3,
			type = "hint",
			icon = "ui/icons/icon_locked.png",
			text = "Locked until this character has unlocked " + requiredWeaponPerks + " more weapon " + (requiredWeaponPerks == 1 ? "perk" : "perks"),
		});
		return false;
	}

	return true;
}
