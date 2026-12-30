# README

This mod reworks the Reforged/Hardened weapon perks around **specific weapon
abilities** rather than broad weapon-category masteries.

## Motivation

The weapon perks in Reforged/Hardened are mostly quite useful for any character
wielding said weapon.
The weapon mastery perks especially are almost always worth taking.
Since there are 3 perks for each weapon, this encourages specializing characters
to specific weapons heavily.

This has the following problems:

- Hybrid weapons can demand 5+ perks, leaving little room for other interesting
  perk choices.
- Weapon swapping on characters in response to different enemy types leads to
  lots of dead perks for that battle, discouraging doing it.
  This is bad because part of the Battle Brothers enemy design is asking the
  player to use the right tool for the job - the game should not discourage
  this!
- Finding new weapons (especially famed weapons) often asks the player to build
  a whole new character from scratch to effectively wield that weapon, which is
  tedious and makes finding said weapons less exciting.

See more discussion at
https://discord.com/channels/1006908336991645757/1582588677740175380.

## Design Overview

In base Reforged/Hardened, weapon masteries bundle `-20%` Fatigue cost for every
skill in a weapon category alongside assorted mechanical bonuses, which
encourages taking all 3 perks in one weapon tree and discourages weapon swapping
or mixing hybrid weapons.

By organizing weapon perks around **abilities** (and merging shared/equivalent
abilities across weapon trees):

- Each ability perk grants **`-20%` Fatigue cost** for its associated abilities,
  plus the relevant existing Hardened effects for those abilities.
- Shared abilities are unified into single cross-weapon perks so
  investing in a technique carries over cleanly between weapons.

---

## Built-In Effects (No Perks Required)

- `Pound` has a `50%` chance to apply `Stunned` on head hits.

---

## Other Modified Perks

### <img src="docs/perks/other_keep_it_simple.png" width="32" align="absmiddle" alt="Keep it Simple"> Keep it Simple

- Tier 1, **Perk Groups**: Laborer
  - Abilities from any weapon type for which you have no perks cost `15%` less Fatigue and gain `+5%` Hitchance.
  - Taking a shared weapon perk disables this effect for all weapon types in that perk; perks that discount specific weapon skills (such as `Crippling Strikes` for `Gash` and `Gouge`, or Swordmaster weapon-fatigue perks) also disable it for those skills. General Fatigue perks (such as `Brawny`, `Finesse`, or `Savage Strength`) do not disable it.

### <img src="docs/perks/other_professional.png" width="32" align="absmiddle" alt="Professional"> Professional

- Tier 1, **Perk Groups**: Special Perks
  - Removes all tier requirements for weapon perks.
  - Gain `10%` less Experience.
  - Refunds itself (`+1` perk point) upon reaching Level `11` (or immediately if unlocked at Level `11` or higher).
  - Cannot be refunded with a Potion of Oblivion.

### <img src="docs/perks/other_weapon_master.png" width="32" align="absmiddle" alt="Weapon Master"> Weapon Master

- Tier 7, **Perk Groups**: Trained
  - Unlock one extra bag slot.
  - While wielding a non-hybrid weapon whose weapon perk group is in your perk tree, gain all weapon perks from that perk group.
  - Can only be unlocked after unlocking `2` other weapon perks.

---

## Cross-Weapon Shared Ability Perks

### <img src="docs/perks/mace_shockwave.png" width="32" align="absmiddle" alt="Shockwave"> Shockwave

- Tier 3, **Perk Groups**: Mace, Hammer, Flail
  - Whenever you stun or kill an enemy with a two-handed non-reach (non-pole) Mace, Hammer, or Flail attack, apply `Dazed` to all enemies adjacent to the target for `1` turn.

### <img src="docs/perks/axe_dismantle.png" width="32" align="absmiddle" alt="Shield Breaker"> Shield Breaker

- Tier 2, **Perk Groups**: Axe, Hammer, Mace, Cleaver, Sword, Throwable
  - `Split Shield` (all weapons) and `Throw Spear` cost `20%` less Fatigue.
  - Deal `+100%` (`2x`) Shield Damage with `Split Shield` and `Throw Spear`.
  - `Split Shield` applies `Dazed` for `1` turn.

### <img src="docs/perks/shared_disarming.png" width="32" align="absmiddle" alt="Disarming"> Disarming

- Tier 3, **Perk Groups**: Axe, Cleaver
  - Unlock `Bearded Blade` with Axes.
  - `Disarm` (Whips) and `Bearded Blade` (Axes) cost `20%` less Fatigue and gain `+10%` Hitchance.
  - Deal `+50%` Critical Damage when hitting an `Unarmed` character in the Body with an Axe or Cleaver.

### <img src="docs/perks/shared_hurricane_of_steel.png" width="32" align="absmiddle" alt="Hurricane of Steel"> Hurricane of Steel

- Tier 5, **Perk Groups**: Axe, Flail
  - `Round Swing` (2H Axe), `Thresh` (2H Flail), and any other surrounding AoE melee weapon ability cost `20%` less Fatigue.
  - `Round Swing` gains `+5%` Hitchance.
  - After using an applicable ability, allow a single-tile movement for free, ignoring Zone of Control (`Hurricane Step`).
  - If an ally is hit by an applicable ability, push them `1` tile away and deal only `20%` Damage to them.

### <img src="docs/perks/shared_follow_through.png" width="32" align="absmiddle" alt="Follow Through"> Follow Through

- Tier 4, **Perk Groups**: Axe, Sword, Cleaver
  - `Split` (2H Sword & Bardiche), `Swing` (2H Sword), `Cleaving Split` (Great Khopesh), and `Cleaving Swing` (Great Khopesh) cost `20%` less Fatigue.
  - `Split` (2H Sword), `Swing`, `Cleaving Split`, and `Cleaving Swing` gain `+10%` Hitchance.
  - Deal `+10%` more Damage (stacking) for every enemy already hit during the attack.

### <img src="docs/perks/shared_crippling_strikes.png" width="32" align="absmiddle" alt="Crippling Strikes"> Crippling Strikes

- Tier 3, **Perk Groups**: Vigorous (replaces Crippling Strikes in Vigorous)
  - Lowers the threshold to inflict temporary injuries by `33%`.
  - `Gash` (Shamshir, Scimitar, Saif, Butcher's Cleaver) and `Gouge` (Voulge) cost `20%` less Fatigue.
  - `Gash` becomes `100%` more effective at inflicting Injuries (`50%` lower injury threshold).

### <img src="docs/perks/shared_can_opener.png" width="32" align="absmiddle" alt="Can Opener"> Can Opener

- Tier 5, **Perk Groups**: Hammer, Polearm
  - `Destroy Armor` (1H Hammers/Picks), `Demolish Armor` (Polehammer, Halberd), and `Sunder` (Halberd) cost `20%` less Fatigue.
  - `50%` of the Armor Damage you deal to one body part with `Destroy Armor`, `Demolish Armor`, or `Sunder` is also dealt to the other body part.

### <img src="docs/perks/shared_control_the_engagement.png" width="32" align="absmiddle" alt="Control the Engagement"> Control the Engagement

- Tier 3, **Perk Groups**: Polearm, Spear
  - `Hook` (Billhook, Hooked Blade) and `Repel` (Pikes, Pitchfork) cost `20%` less Fatigue and gain `+15%` Hitchance.
  - Trigger a positive Morale Check for all friendly characters that `Hook` or `Repel` moved an enemy away from.
  - If `Hook` or `Repel` moves an enemy next to a friendly character, that character deals `+20%` more Damage to the moved enemy with their first attack against them on their next turn.
  - Making an enemy take fall damage with `Hook` or `Repel` is guaranteed to cause an injury.

---

## Weapon-Specific Ability Perks

*(Shared perks listed above also appear in the weapon groups specified in their **Perk Groups** line.)*

### 1. Axe

#### <img src="docs/perks/axe_dismemberment.png" width="32" align="absmiddle" alt="Dismemberment"> Dismemberment

- Tier 6, **Perk Groups**: Axe
  - `Chop`, `Split Man`, and `Hew` cost `20%` less Fatigue.
  - When inflicting an injury with an Axe attack, if you meet the threshold for the lowest possible injury, instead inflict one with the highest threshold.
  - Gain `+20%` chance to hit the body part with the most temporary injuries with Axe attacks.

### 2. Bow

#### <img src="docs/perks/bow_target_practice.png" width="32" align="absmiddle" alt="Sniper"> Sniper

- Tier 2, **Perk Groups**: Bow
  - `Aimed Shot` costs `20%` less Fatigue and has `+1` Range.
  - Bow attacks are `50%` less likely to hit Cover when you have no clear line of fire on your target.

#### <img src="docs/perks/bow_quick_shot.png" width="32" align="absmiddle" alt="Quick Shot"> Quick Shot

- Tier 4, **Perk Groups**: Bow
  - `Quick Shot` costs `20%` less Fatigue and `-1` Action Point.
  - Every subsequent use of `Quick Shot` on the same turn has `-10%` Hitchance (stacking).

#### <img src="docs/perks/bow_trick_shooter.png" width="32" align="absmiddle" alt="Trick Arrows"> Trick Arrows

- Tier 7, **Perk Groups**: Bow
  - Unlock `Arrow to the Knee` and `Flaming Arrow` with Bows.
  - `Arrow to the Knee` and `Flaming Arrow` cost `20%` less Fatigue.
  - All Bow skills that you have not used yet this battle have `+15%` Hitchance.

### 3. Cleaver

#### <img src="docs/perks/cleaver_mauler.png" width="32" align="absmiddle" alt="Finisher"> Finisher

- Tier 2, **Perk Groups**: Cleaver
  - `Decapitate` costs `20%` less Fatigue.
  - Once per round during your turn, when you move next to an injured enemy while wielding a Cleaver, recover `3` Action Points.

#### <img src="docs/perks/cleaver_sanguinary.png" width="32" align="absmiddle" alt="Sanguinary"> Sanguinary

- Tier 6, **Perk Groups**: Cleaver
  - `Cleave`, `Heavy Cleave`, `Great Cleave`, `Voulge Cleave`, and `Whip` cost `20%` less Fatigue.
  - Non-AoE Cleaver attacks that inflict `Bleeding` inflict `5` additional stacks of `Bleeding`.

### 4. Crossbow & Firearms

#### <img src="docs/perks/crossbow_ready_to_go.png" width="32" align="absmiddle" alt="Ready to go"> Ready to go

- Tier 2, **Perk Groups**: Crossbow & Firearms
  - `Reload` (Crossbows and Handgonnes) costs `20%` less Fatigue.
  - Crossbows and Firearms start each battle loaded, including those carried in the bag, if the correct ammunition is equipped.
  - `Reload` with Handgonnes costs `-1` Action Point.

#### <img src="docs/perks/crossbow_iron_sights.png" width="32" align="absmiddle" alt="Iron Sights"> Iron Sights

- Tier 5, **Perk Groups**: Crossbow & Firearms
  - Unlock `Take Aim` with Crossbows and Firearms.
  - `Take Aim`, `Shoot Bolt`, `Shoot Heavy Bolt`, `Fire Handgonne`, and `Ignite` cost `20%` less Fatigue.
  - Gain `+1%` chance to hit the head for every `3` Initiative you have with Crossbows and Firearms.
  - Gain `+1` Vision while wielding a Crossbow or Firearm if you wear a Helmet with a vision penalty.

### 5. Dagger

#### <img src="docs/perks/dagger_between_the_ribs.png" width="32" align="absmiddle" alt="Fight Dirty"> Fight Dirty

- Tier 2, **Perk Groups**: Dagger
  - For every character surrounding your target (except the first), Dagger attacks deal `+10%` more Damage, gain `+10%` Armor Penetration, and have `-10%` chance to hit the head.
  - While wielding a Dagger, once per round, the first use of your offhand item weighing less than `10` costs `0` Action Points.

#### <img src="docs/perks/dagger_going_in_for_the_kill.png" width="32" align="absmiddle" alt="Going in for the Kill"> Going in for the Kill

- Tier 4, **Perk Groups**: Dagger
  - `Deathblow` and `Puncture` cost `20%` less Fatigue and `-1` Action Point.
  - `Puncture` deals `+10%` more Damage if the target is injured.

#### <img src="docs/perks/dagger_hit_and_run.png" width="32" align="absmiddle" alt="Hit and Run"> Hit and Run

- Tier 7, **Perk Groups**: Dagger
  - `Stab` costs `20%` less Fatigue.
  - 1-tile Dagger attacks can target enemies up to `2` tiles away, moving `1` tile closer before the attack and automatically returning to your original tile on a hit.

### 6. Flail

#### <img src="docs/perks/flail_mastery.png" width="32" align="absmiddle" alt="Flail Mastery"> Flail Mastery

- Tier 2, **Perk Groups**: Flail
  - `Flail`, `Lash`, `Hail`, `Cascade`, `Pound`, `Poleflail`, and `Pole Lash` cost `20%` less Fatigue.
  - `Lash`, `Hail`, and `Pole Lash` ignore the defense bonus granted by shields, but not `Shieldwall`.
  - After you use any Flail skill, gain `From all Sides`.

#### <img src="docs/perks/flail_whirling_death.png" width="32" align="absmiddle" alt="Whirling Death"> Whirling Death

- Tier 2, **Perk Groups**: Flail
  - Unlock `Whirling Death` stance with Flails.
  - `Whirling Death` costs `20%` less Fatigue.

#### <img src="docs/perks/flail_spinner.png" width="32" align="absmiddle" alt="Flail Spinner"> Flail Spinner

- Tier 7, **Perk Groups**: Flail
  - Whenever you use a Flail attack during your turn, perform a free extra use of the same skill on a different valid enemy within `2` tiles (`-50%` Damage).

### 7. Hammer

#### <img src="docs/perks/hammer_breakthrough.png" width="32" align="absmiddle" alt="Breakthrough"> Breakthrough

- Tier 2, **Perk Groups**: Hammer
  - `Shatter` costs `20%` less Fatigue and gains `+5%` Hitchance.
  - Knockback chance with `Shatter` equals your Ranged Skill (`%`), and `Shatter` knocks enemies back `+1` additional tile for every `40` Ranged Skill you have.
  - Stagger chance with `Shatter` equals your Initiative (`%`).

#### <img src="docs/perks/hammer_mastery.png" width="32" align="absmiddle" alt="Hammer Mastery"> Hammer Mastery

- Tier 4, **Perk Groups**: Hammer
  - Unlock `Pummel` with Hammers.
  - `Pummel`, `Batter` (1H & Polehammer), and `Smite` cost `20%` less Fatigue.
  - Whenever you hit a `Staggered` character with a Hammer attack, apply `Dazed` for `1` turn.

#### <img src="docs/perks/hammer_full_force.png" width="32" align="absmiddle" alt="Full Force"> Full Force

- Tier 6, **Perk Groups**: Hammer
  - Whenever you use a Hammer attack during your turn, spend all remaining Action Points and deal `+8%` more Damage and Shield Damage per Action Point spent this way (doubled for one-handed weapons).

### 8. Mace

#### <img src="docs/perks/mace_concussive_strikes.png" width="32" align="absmiddle" alt="Concussive Strikes"> Concussive Strikes

- Tier 3, **Perk Groups**: Mace
  - `Knock Out`, `Strike Down`, and `Knock Over` cost `20%` less Fatigue.
  - `Knock Out` and `Knock Over` have a `100%` chance to apply `Stunned`.
  - `Strike Down` stuns the target for `+1` additional turn.

#### <img src="docs/perks/mace_bone_breaker.png" width="32" align="absmiddle" alt="Bone Breaker"> Bone Breaker

- Tier 5, **Perk Groups**: Mace
  - `Bash`, `Cudgel`, and `Crumble` cost `20%` less Fatigue.
  - `75%` of the Armor Damage you deal with Mace attacks is treated as additional Hitpoint Damage for the purpose of inflicting temporary injuries.

### 9. Polearm

#### <img src="docs/perks/polearm_long_reach.png" width="32" align="absmiddle" alt="Long Reach"> Long Reach

- Tier 2, **Perk Groups**: Polearm
  - `Strike`, `Impale` (including Halberd), `Reap`, and `Rupture` cost `20%` less Fatigue.
  - Enemies at a distance of `2` tiles that you can target with a Polearm skill count as surrounded by you while it is not your turn (disabled while Stunned or Fleeing).

#### <img src="docs/perks/polearm_leverage.png" width="32" align="absmiddle" alt="Leverage"> Leverage

- Tier 7, **Perk Groups**: Polearm
  - Your first Polearm attack each turn costs `-1` Action Point for every adjacent ally.
  - Gain `Bolster` (once per round, trigger a positive Morale Check for adjacent allies when attacking with a Polearm while not engaged in melee, promoting at most one to Confident).

### 10. Spear

#### <img src="docs/perks/spear_stand_your_ground.png" width="32" align="absmiddle" alt="Stand Your Ground"> Stand Your Ground

- Tier 3, **Perk Groups**: Spear
  - `Spearwall` costs `20%` less Fatigue.
  - `Spearwall` can be used while engaged in melee and is no longer disabled when enemies overcome it.

#### <img src="docs/perks/spear_through_the_gaps.png" width="32" align="absmiddle" alt="Through the Gaps"> Through the Gaps

- Tier 6, **Perk Groups**: Spear
  - `Thrust` and `Prong` cost `75%` less Fatigue.
  - Spear attacks against armored targets always target the body part with the lowest armor, and no longer deal Critical Damage on head hits.
  - `Reach Advantage` grants an additional `+15%` Melee Skill while wielding a Spear.

### 11. Sword

#### <img src="docs/perks/sword_tempo.png" width="32" align="absmiddle" alt="Tempo"> Tempo

- Tier 4, **Perk Groups**: Sword
  - Unlock `Passing Step` with Swords.
  - `Slash`, `Overhead Strike`, `Lunge`, `Skewer`, `Perforate`, `Sword Thrust`, `Lightbringer`, and `Passing Step` cost `20%` less Fatigue.
  - While wielding a Sword, gain `+10%` Initiative until the start of your next turn for each tile moved during your turn.
  - Whenever you attack an enemy whose turn has already started with a Sword, lower their Initiative by a stacking `15%` (up to `90%`) until the start of their next turn.

#### <img src="docs/perks/sword_en_garde.png" width="32" align="absmiddle" alt="En Garde"> En Garde

- Tier 7, **Perk Groups**: Sword
  - `Riposte` costs `20%` less Fatigue.
  - While wielding a Sword, gain `+10` Melee Skill while it is not your turn.
  - `Riposte` is no longer removed when you get hit or perform a counter-attack.
  - Recover `1` Action Point whenever an enemy misses a Melee Attack against you while wielding a Sword.

### 12. Throwable

*(Opportunist is removed.)*

#### <img src="docs/perks/throwable_toolbox.png" width="32" align="absmiddle" alt="Toolbox"> Toolbox

- Tier 2, **Perk Groups**: Throwable
  - Unlock one extra bag slot (does not work if you have `Weapon Master`).
  - Piercing Throwable attacks apply `Took an Arrow to the Knee` when hitting the body.
  - Cutting Throwable attacks apply `Overwhelmed`.
  - Headshots with Blunt Throwable attacks apply `Staggered`; all hits with Blunt Throwable attacks apply `Stunned` if the target is already `Staggered`.
  - `Throwing Spear` deals `2x` Damage to shields.

#### <img src="docs/perks/throwable_opportunist.png" width="32" align="absmiddle" alt="Catch!"> Catch!

- Tier 5, **Perk Groups**: Throwable
  - All Throwable attacks (except `Throw Spear`) cost `20%` less Fatigue.
  - Your first Throwable attack each round deals `+30%` Damage.
  - Once per round, after using a Throwable attack, swapping any item becomes a free action.
  - After moving `3` tiles during your turn, Throwable attacks cost `-5` Action Points until you use a Throwable attack, wait, or end your turn.
