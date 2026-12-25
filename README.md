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

As a side goal, I also tried to bundle together perk effects to encourage use of
abilities that I personally think are underpowered so that the player is
encouraged to use them more.
For example, the "pummel" ability for hammers is now tied to the new "mastery"
hammer perk, perhaps making it so players make more use of it.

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

- **Weapon Groups:** Laborer (Tier 1)
- **Effects:**
  - Grants `-15%` Fatigue cost and `+5%` Hitchance for all abilities from any weapon type that you have no perks for.
  - *Note:* Taking a shared weapon perk that belongs to multiple weapon types disables this effect for all of those weapon types; perks that discount specific weapon skills (such as `Crippling Strikes` for `Gash`/`Gouge`) also disable it for those skills (general Fatigue perks like `Brawny` or `Finesse` do not).

### <img src="docs/perks/other_weapon_master.png" width="32" align="absmiddle" alt="Weapon Master"> Weapon Master

- **Weapon Groups:** Special / Weapon Master
- **Effects:**
  - Requires just `2` other weapon perks to be unlocked.
  - Grants all weapon perks from unlocked weapon perk groups for your equipped non-hybrid weapon.

---

## Cross-Weapon Shared Ability Perks

### <img src="docs/perks/mace_shockwave.png" width="32" align="absmiddle" alt="Shockwave"> Shockwave

- **Weapon Groups:** Mace, Hammer, Flail
- **Tier:** 3
- **Abilities:** All 2H attacks, excluding reach (pole) weapons
- **Effects:**
  - Whenever you stun or kill an enemy, apply `Dazed` to all enemies adjacent to the target for `1` turn.

### <img src="docs/perks/axe_dismantle.png" width="32" align="absmiddle" alt="Shield Breaker"> Shield Breaker

- **Weapon Groups:** Axe, Hammer, Mace, Cleaver, Sword, Throwable
- **Tier:** 2
- **Abilities:** `Split Shield` (all weapons), `Throw Spear`
- **Effects:**
  - `-20%` Fatigue cost for `Split Shield` and `Throw Spear`.
  - Deal `+100%` (`2x`) Shield Damage with `Split Shield` and `Throw Spear`.
  - `Split Shield` applies `Dazed` for `1` turn.

### <img src="docs/perks/shared_disarming.png" width="32" align="absmiddle" alt="Disarming"> Disarming

- **Weapon Groups:** Axe, Cleaver
- **Tier:** 3
- **Abilities:** `Disarm` (Whips), `Bearded Blade` (Axes)
- **Effects:**
  - `-20%` Fatigue cost for `Disarm` and `Bearded Blade`.
  - Unlock `Bearded Blade` (Axes).
  - `Disarm` and `Bearded Blade` gain `+10%` Hitchance.
  - Deal `+50%` Critical Damage when hitting an `Unarmed` character in the Body.

### <img src="docs/perks/shared_hurricane_of_steel.png" width="32" align="absmiddle" alt="Hurricane of Steel"> Hurricane of Steel

- **Weapon Groups:** Axe, Flail
- **Tier:** 5
- **Abilities:** `Round Swing` (2H Axe), `Thresh` (2H Flail), and any ability that hits all surrounding targets
- **Effects:**
  - `-20%` Fatigue cost for `Round Swing` and other applicable abilities.
  - `Round Swing` gains `+5%` Hitchance.
  - After using an applicable ability, allow a single-tile movement for free, ignoring Zone of Control (`Hurricane Step`).
  - If an ally is hit by an applicable ability, push them `1` tile away and deal only `20%` damage to them.

### <img src="docs/perks/shared_follow_through.png" width="32" align="absmiddle" alt="Follow Through"> Follow Through

- **Weapon Groups:** Axe, Sword, Cleaver
- **Tier:** 4
- **Abilities:** `Split` (2H Sword & Bardiche), `Swing` (2H Sword), `Cleaving Split` & `Cleaving Swing` (Great Khopesh)
- **Effects:**
  - `-20%` Fatigue cost for `Split`, `Swing`, `Cleaving Split`, and `Cleaving Swing`.
  - `Split`, `Swing`, `Cleaving Split`, and `Cleaving Swing` gain `+10%` Hitchance.
  - Deal `+10%` Damage (stacking) for every enemy already hit during the attack.

### <img src="docs/perks/shared_crippling_strikes.png" width="32" align="absmiddle" alt="Crippling Strikes"> Crippling Strikes

- **Weapon Groups:** Vigorous (replaces Crippling Strikes at Tier 3)
- **Tier:** 3
- **Abilities:** `Gash` (Shamshir, Scimitar, Saif, Butcher's Cleaver), `Gouge` (Voulge)
- **Effects:**
  - Lowers the threshold to inflict temporary injuries by `33%`.
  - `-20%` Fatigue cost for `Gash` and `Gouge`.
  - `Gash` becomes `100%` more effective at inflicting Injuries (`50%` lower injury threshold).

### <img src="docs/perks/shared_can_opener.png" width="32" align="absmiddle" alt="Can Opener"> Can Opener

- **Weapon Groups:** Hammer, Polearm
- **Tier:** 5
- **Abilities:** `Destroy Armor` (1H Hammers/Picks), `Demolish Armor` (Polehammer, Halberd), `Sunder` (Halberd)
- **Effects:**
  - `-20%` Fatigue cost for `Destroy Armor`, `Demolish Armor`, and `Sunder`.
  - `50%` of the Armor Damage you deal to one body part is also dealt to the other body part.

### <img src="docs/perks/shared_control_the_engagement.png" width="32" align="absmiddle" alt="Control the Engagement"> Control the Engagement

- **Weapon Groups:** Polearm, Spear
- **Tier:** 3
- **Abilities:** `Hook` (Billhook, Hooked Blade), `Repel` (Pikes, Pitchfork)
- **Effects:**
  - `-20%` Fatigue cost for `Hook` and `Repel`.
  - `Hook` and `Repel` gain `+15%` Hitchance.
  - Trigger a positive morale check for all friendly characters that these abilities moved an enemy away from.
  - If these abilities move an enemy next to a friendly character, that character deals `+20%` more damage to the moved enemy with their first attack against them on their next turn.
  - Making an enemy take fall damage with these abilities is guaranteed to cause an injury.

---

## Weapon-Specific Ability Perks

*(Shared perks listed above also appear in the weapon groups specified under their **Weapon Groups** line.)*

### 1. Axe (`pg.rf_axe`)

#### <img src="docs/perks/axe_dismemberment.png" width="32" align="absmiddle" alt="Dismemberment"> Dismemberment

- **Weapon Groups:** Axe
- **Tier:** 6
- **Abilities:** `Chop`, `Split Man`, `Hew`
- **Effects:**
  - `-20%` Fatigue cost for `Chop`, `Split Man`, and `Hew`.
  - When inflicting an injury with an attack, upgrade from the lowest threshold to an injury with the highest threshold.
  - `+20%` chance to hit the body part with the most temporary injuries.

### 2. Bow (`pg.rf_bow`)

#### <img src="docs/perks/bow_target_practice.png" width="32" align="absmiddle" alt="Sniper"> Sniper

- **Weapon Groups:** Bow
- **Tier:** 2
- **Abilities:** `Aimed Shot`
- **Effects:**
  - `-20%` Fatigue cost for `Aimed Shot`.
  - `Aimed Shot` attacks have `+1` Range.
  - Attacks are `50%` less likely to hit Cover when you have no clear line of fire.

#### <img src="docs/perks/bow_quick_shot.png" width="32" align="absmiddle" alt="Quick Shot"> Quick Shot

- **Weapon Groups:** Bow
- **Tier:** 4
- **Abilities:** `Quick Shot`
- **Effects:**
  - `-20%` Fatigue cost for `Quick Shot`.
  - `Quick Shot` costs `-1` AP to use.
  - Every subsequent use of `Quick Shot` on the same turn has `-10%` Hitchance (stacking).

#### <img src="docs/perks/bow_trick_shooter.png" width="32" align="absmiddle" alt="Trick Arrows"> Trick Arrows

- **Weapon Groups:** Bow
- **Tier:** 7
- **Abilities:** `Arrow to the Knee`, `Flaming Arrow`
- **Effects:**
  - `-20%` Fatigue cost for `Arrow to the Knee` and `Flaming Arrow`.
  - Unlock `Arrow to the Knee`.
  - Unlock `Flaming Arrow`.
  - All Bow skills that you have not used yet this battle gain `+15%` Hitchance.

### 3. Cleaver (`pg.rf_cleaver`)

#### <img src="docs/perks/cleaver_mauler.png" width="32" align="absmiddle" alt="Finisher"> Finisher

- **Weapon Groups:** Cleaver
- **Tier:** 2
- **Abilities:** `Decapitate`
- **Effects:**
  - `-20%` Fatigue cost for `Decapitate`.
  - Once per round during your turn, when you move next to an injured enemy, recover `3` AP.

#### <img src="docs/perks/cleaver_sanguinary.png" width="32" align="absmiddle" alt="Sanguinary"> Sanguinary

- **Weapon Groups:** Cleaver
- **Tier:** 6
- **Abilities:** `Cleave`, `Heavy Cleave`, `Great Cleave`, `Voulge Cleave`, `Whip`
- **Effects:**
  - `-20%` Fatigue cost for `Cleave`, `Heavy Cleave`, `Great Cleave`, `Voulge Cleave`, and `Whip`.
  - Non-AoE Cleaver attacks that inflict `Bleeding` inflict `5` additional stacks of `Bleeding`.

### 4. Crossbow & Firearms (`pg.rf_crossbow`)

#### <img src="docs/perks/crossbow_ready_to_go.png" width="32" align="absmiddle" alt="Ready to go"> Ready to go

- **Weapon Groups:** Crossbow & Firearms
- **Tier:** 2
- **Abilities:** `Reload` (Crossbow & Handgonne)
- **Effects:**
  - `-20%` Fatigue cost for `Reload` (Crossbows and Handgonnes).
  - Crossbows and Firearms start each battle loaded, including those carried in the bag, if matching ammunition is equipped.
  - `Reload` with Handgonnes costs `-1` AP.

#### <img src="docs/perks/crossbow_iron_sights.png" width="32" align="absmiddle" alt="Iron Sights"> Iron Sights

- **Weapon Groups:** Crossbow & Firearms
- **Tier:** 5
- **Abilities:** `Take Aim`, `Shoot Bolt`, `Shoot Heavy Bolt`, `Fire Handgonne`, `Ignite`
- **Effects:**
  - `-20%` Fatigue cost for `Take Aim`, `Shoot Bolt`, `Shoot Heavy Bolt`, `Fire Handgonne`, and `Ignite`.
  - Unlock `Take Aim`.
  - Gain `+1%` chance to hit the head for every `3` Initiative you have.
  - Gain `+1` Vision if you wear a Helmet with a vision penalty.

### 5. Dagger (`pg.rf_dagger`)

#### <img src="docs/perks/dagger_between_the_ribs.png" width="32" align="absmiddle" alt="Fight Dirty"> Fight Dirty

- **Weapon Groups:** Dagger
- **Tier:** 2
- **Effects:**
  - For every character surrounding your target (except the first), deal `+10%` Damage, gain `+10%` Armor Penetration, and `-10%` chance to hit the head.
  - Once per round, the first use of your offhand item weighing less than `10` costs `0` AP.

#### <img src="docs/perks/dagger_going_in_for_the_kill.png" width="32" align="absmiddle" alt="Going in for the Kill"> Going in for the Kill

- **Weapon Groups:** Dagger
- **Tier:** 4
- **Abilities:** `Deathblow`, `Puncture`
- **Effects:**
  - `-20%` Fatigue cost for `Deathblow` and `Puncture`.
  - `Deathblow` and `Puncture` cost `-1` AP.
  - `Puncture` deals `+10%` more damage if the target is injured.

#### <img src="docs/perks/dagger_hit_and_run.png" width="32" align="absmiddle" alt="Hit and Run"> Hit and Run

- **Weapon Groups:** Dagger
- **Tier:** 7
- **Abilities:** `Stab`
- **Effects:**
  - `-20%` Fatigue cost for `Stab`.
  - 1-tile Dagger attacks can target enemies up to `2` tiles away, moving `1` tile closer before attacking and returning to your original tile on hit.

### 6. Flail (`pg.rf_flail`)

#### <img src="docs/perks/flail_mastery.png" width="32" align="absmiddle" alt="Flail Mastery"> Flail Mastery

- **Weapon Groups:** Flail
- **Tier:** 2
- **Abilities:** `Flail`, `Lash`, `Hail`, `Cascade`, `Pound`, `Poleflail`, `Pole Lash`
- **Effects:**
  - `-20%` Fatigue cost for `Flail`, `Lash`, `Hail`, `Cascade`, `Pound`, `Poleflail`, and `Pole Lash`.
  - `Lash`, `Hail`, and `Pole Lash` ignore the defense bonus granted by shields, but not `Shieldwall`.
  - After using any Flail skill, gain `From all Sides`.

#### <img src="docs/perks/flail_whirling_death.png" width="32" align="absmiddle" alt="Whirling Death"> Whirling Death

- **Weapon Groups:** Flail
- **Tier:** 2
- **Abilities:** `Whirling Death`
- **Effects:**
  - `-20%` Fatigue cost for `Whirling Death`.
  - Unlock `Whirling Death` stance.

#### <img src="docs/perks/flail_spinner.png" width="32" align="absmiddle" alt="Flail Spinner"> Flail Spinner

- **Weapon Groups:** Flail
- **Tier:** 7
- **Effects:**
  - Whenever you use a Flail attack during your turn, perform a free extra use of the same skill on a different valid enemy within `2` tiles (`-50%` Damage).

### 7. Hammer (`pg.rf_hammer`)

#### <img src="docs/perks/hammer_mastery.png" width="32" align="absmiddle" alt="Hammer Mastery"> Hammer Mastery

- **Weapon Groups:** Hammer
- **Tier:** 4
- **Abilities:** `Pummel`, `Batter`, `Smite`
- **Effects:**
  - `-20%` Fatigue cost for `Pummel`, `Batter`, and `Smite`.
  - Unlock `Pummel`.
  - Whenever you hit a `Staggered` character, apply `Dazed` for `1` turn.

#### <img src="docs/perks/hammer_breakthrough.png" width="32" align="absmiddle" alt="Breakthrough"> Breakthrough

- **Weapon Groups:** Hammer
- **Tier:** 2
- **Abilities:** `Shatter`
- **Effects:**
  - `-20%` Fatigue cost for `Shatter`.
  - `Shatter` gains `+5%` Hitchance.
  - Knockback chance with `Shatter` equals your Ranged Skill (`%`), knocking back `+1` tile per `40` Ranged Skill.
  - Stagger chance with `Shatter` equals your Initiative (`%`).

#### <img src="docs/perks/hammer_full_force.png" width="32" align="absmiddle" alt="Full Force"> Full Force

- **Weapon Groups:** Hammer
- **Tier:** 6
- **Abilities:** All Hammer attacks
- **Effects:**
  - Whenever you use a Hammer attack during your turn, spend all remaining AP to deal `+8%` Damage and Shield Damage per AP spent (doubled for one-handed weapons).

### 8. Mace (`pg.rf_mace`)

#### <img src="docs/perks/mace_concussive_strikes.png" width="32" align="absmiddle" alt="Concussive Strikes"> Concussive Strikes

- **Weapon Groups:** Mace
- **Tier:** 3
- **Abilities:** `Knock Out`, `Strike Down`, `Knock Over`
- **Effects:**
  - `-20%` Fatigue cost for `Knock Out`, `Strike Down`, and `Knock Over`.
  - `Knock Out` and `Knock Over` have a `100%` chance to apply `Stunned`.
  - `Strike Down` stuns the target for `+1` additional turn.

#### <img src="docs/perks/mace_bone_breaker.png" width="32" align="absmiddle" alt="Bone Breaker"> Bone Breaker

- **Weapon Groups:** Mace
- **Tier:** 5
- **Abilities:** `Bash`, `Cudgel`, `Crumble`
- **Effects:**
  - `-20%` Fatigue cost for `Bash`, `Cudgel`, and `Crumble`.
  - `75%` of Armor Damage you deal counts as additional Hitpoint Damage for the purpose of inflicting injuries.

### 9. Polearm (`pg.rf_polearm`)

#### <img src="docs/perks/polearm_long_reach.png" width="32" align="absmiddle" alt="Long Reach"> Long Reach

- **Weapon Groups:** Polearm
- **Tier:** 2
- **Abilities:** `Strike`, `Impale` (incl. Halberd), `Rupture`, `Reap`
- **Effects:**
  - `-20%` Fatigue cost for `Strike`, `Impale`, `Reap`, and `Rupture`.
  - Targetable enemies at a distance of `2` tiles count as surrounded by you while it is not your turn (disabled while Stunned or Fleeing).

#### <img src="docs/perks/polearm_leverage.png" width="32" align="absmiddle" alt="Leverage"> Leverage

- **Weapon Groups:** Polearm
- **Tier:** 7
- **Effects:**
  - Your first Polearm attack each turn costs `-1` AP per adjacent ally.
  - Gain `Bolster`.

### 10. Spear (`pg.rf_spear`)

#### <img src="docs/perks/spear_stand_your_ground.png" width="32" align="absmiddle" alt="Stand Your Ground"> Stand Your Ground

- **Weapon Groups:** Spear
- **Tier:** 3
- **Abilities:** `Spearwall`
- **Effects:**
  - `-20%` Fatigue cost for `Spearwall`.
  - `Spearwall` can be used while engaged in melee and is no longer disabled when enemies overcome it.

#### <img src="docs/perks/spear_through_the_gaps.png" width="32" align="absmiddle" alt="Through the Gaps"> Through the Gaps

- **Weapon Groups:** Spear
- **Tier:** 6
- **Abilities:** `Thrust`, `Prong`
- **Effects:**
  - `-75%` Fatigue cost for `Thrust` and `Prong`.
  - Attacks against armored targets always target the body part with the lowest armor (no headshot Critical Damage).
  - `Reach Advantage` grants an additional `+15%` Melee Skill.

### 11. Sword (`pg.rf_sword`)

#### <img src="docs/perks/sword_tempo.png" width="32" align="absmiddle" alt="Tempo"> Tempo

- **Weapon Groups:** Sword
- **Tier:** 4
- **Abilities:** `Slash`, `Overhead Strike`, `Lunge`, `Sword Thrust`, `Lightbringer`, `Passing Step`
- **Effects:**
  - `-20%` Fatigue cost for `Slash`, `Overhead Strike`, `Lunge`, `Sword Thrust`, `Lightbringer`, and `Passing Step`.
  - Unlock `Passing Step`.
  - Gain `+10%` Initiative per tile moved during your turn until the start of your next turn.
  - Whenever you attack an enemy whose turn has already started, lower their Initiative by a stacking `15%` (up to `90%`) until the start of their next turn.

#### <img src="docs/perks/sword_en_garde.png" width="32" align="absmiddle" alt="En Garde"> En Garde

- **Weapon Groups:** Sword
- **Tier:** 7
- **Abilities:** `Riposte`
- **Effects:**
  - `-20%` Fatigue cost for `Riposte`.
  - Gain `+10` Melee Skill while it is not your turn.
  - `Riposte` is no longer removed when hit or counter-attacking.
  - Recover `1` AP whenever an enemy misses a Melee Attack against you.

### 12. Throwable (`pg.rf_throwing`)

*(Opportunist is removed.)*

#### <img src="docs/perks/throwable_toolbox.png" width="32" align="absmiddle" alt="Toolbox"> Toolbox

- **Weapon Groups:** Throwable
- **Tier:** 2
- **Effects:**
  - Unchanged from Hardened (`+1` bag slot unless Weapon Master, Piercing body hits apply `Took an Arrow to the Knee`, Cutting attacks apply `Overwhelmed`, Blunt headshots apply `Staggered` or `Stunned` if already Staggered, `Throwing Spear` deals `2x` Shield Damage).

#### <img src="docs/perks/throwable_opportunist.png" width="32" align="absmiddle" alt="Catch!"> Catch!

- **Weapon Groups:** Throwable
- **Tier:** 5
- **Abilities:** All Throwable attacks
- **Effects:**
  - `-20%` Fatigue cost for all Throwable attacks (except `Throw Spear`, which is covered by `Shield Breaker`).
  - Your first Throwable attack each round deals `+30%` Damage.
  - Once per round, after using a Throwable attack, swapping any item is a free action.
  - After moving `3` tiles during your turn, Throwable attacks cost `-5` AP until you use a Throwable attack, wait, or end your turn.
