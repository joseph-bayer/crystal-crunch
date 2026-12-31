# Pokémon Crystal Crunch

> **Disclaimer:** Generative AI was used as a code assistant for some systems programming. All art/maps/dialogue (and everything creative) was made by myself and the community or was commissioned from real artists.

This is an enhancement hack of Pokémon Crystal that spices things up with followers, overworld mon, lots of new forms for existing Pokémon, an attempt to make Unown more important to your journey, a bunch of easter eggs and quality life improvements, and so much more. All systems were designed with a pre-Gen 3 mindset. Other hacks already port new features like abilities, moves, and items from later generations into Crystal (and do it incredibly well), so I don't see a reason to tread the same ground. There are exceptions to this rule when it comes to QoL - for example, the storage system now uses the Gen 3 UI.

## Status

Still in playtesting. Don't be surprised if you find bugs! Future updates may break existing saves. More features, quality of life improvements, and easter eggs are in the pipeline.

## Download

Get the `.bps` patch from the [latest release](https://github.com/joseph-bayer/crystal-crunch/releases/latest) and apply it to your own Pokémon Crystal ROM. See [How do I patch the game?](#how-do-i-patch-the-game) for the steps.

Want to choose any starter or create your own custom one? Try the [Starter Injector](https://joseph-bayer.github.io/crystal-crunch-starter-injector/) (see [Starter Injector](#starter-injector)).

## Screenshots

<p>
<img src="screenshots/1-title.png">
<img src="screenshots/2-starters.png">
<img src="screenshots/3-rattatas.png">
<img src="screenshots/4-newbox.png">
<img src="screenshots/5-overworld-mon.png">
<img src="screenshots/6-guild-swarm.png">
<img src="screenshots/7-swarms-on-map.png">
<img src="screenshots/8-rb-form-jiggly.png">
<img src="screenshots/9-rematches-on-map.png">
<img src="screenshots/10-gifts-on-map.png">
<img src="screenshots/11-overworld-mon.png">
<img src="screenshots/12-overworld-beasts.png">
<img src="screenshots/13-shamans-house.png">
<img src="screenshots/14-hidden-power-stats.png">
<img src="screenshots/15-overworld-unown.png">
<img src="screenshots/16-daycare-outside-fence.png">
<img src="screenshots/17-egg-follower.png">
<img src="screenshots/18-apricorn-forest.png">
<img src="screenshots/19-open-league-erika.png">
<img src="screenshots/20-5-color-brock.png">
<img src="screenshots/21-pewter-museum.png">
<img src="screenshots/22-blackjack-title.png">
<img src="screenshots/23-blackjack-playfield.png">
<img src="screenshots/24-rb-mon-stats.png">
<img src="screenshots/25-cosmetic-form-flying-pika.png">
<img src="screenshots/26-cosmetic-form-xl-magikarp.png">
<img src="screenshots/27-dex-alakazam-egg-moves.png">
<img src="screenshots/28-dex-ditto-locations.png">
<img src="screenshots/29-moped.png">
<img src="screenshots/30-trainer-color.png">
<img src="screenshots/31-mystery-island.png">
<img src="screenshots/32-crane-game-pokecenter.png">
<img src="screenshots/33-crane-game-carrying.png">
<img src="screenshots/34-pokegear-ball.png">
</p>

## Features

### All 251 Pokémon
- Where to find the legendaries is in [spoilers.md](spoilers.md).

### Following Pokémon
<details>
<summary>Show details</summary>

<img src="screenshots/3-rattatas.png">

- Press **Select** on a party member to make it your follower.
- A fainted follower waits in its Poké Ball, and comes back out when you heal it.
- Eggs can follow you too!
- At a Pokémon Center, your follower hops onto the counter while you heal, like Pikachu in Yellow.

</details>

### Starter Injector
<details>
<summary>Show details</summary>

Start the game with the partner you want, using the **[Crystal Crunch Starter Injector](https://joseph-bayer.github.io/crystal-crunch-starter-injector/)**.

- Pick any of the 251, in any form, normal, shiny or alternate shiny. Or make Pokémon of your own: a whole new line, or new members of one of the game's lines, such as a new evolution or a new baby.
- It works in your browser on your own patched ROM. Patch a fresh copy of the game, load it on the page, choose your starter, and download the result.
- For your own custom Pokémon, upload/enter their pictures, stats, moves, evolutions, Pokédex entry and cry. Save your work as a pack (one `.zip`) to share it with others, save your progress, or load it again later.
- New Pokémon can't be traded or battled over a link: the Cable Club turns them away, since other games wouldn't know them.

</details>

### Wild Pokémon in the Overworld
<details>
<summary>Show details</summary>

<img src="screenshots/5-overworld-mon.png">

- Many routes and towns have Pokémon wandering in the open.
- Walk into one to start a wild battle.
- What you see is what you fight - a shiny out in the grass is shiny in the battle.
- They are worth chasing: better DVs, far more likely to be holding an item, and better shiny odds than the same Pokémon in the grass.
- Some know egg moves or otherwise unobtainable moves.
- A chime plays when you walk into an area where a shiny is out on the map. Shiny roaming legendaries chime too.
- The last 5 shinies that turn up among wandering Pokémon are remembered: leave, battle something else, or save and quit, and the shiny is still there until you battle it (see [What are the shiny rates?](#what-are-the-shiny-rates)).
- Who turns up is decided fresh each time you enter an area, so it is worth passing back through.

</details>


### Blackjack!
<details>
<summary>Show details</summary>

<img src="screenshots/22-blackjack-title.png">
<img src="screenshots/23-blackjack-playfield.png">

- Play blackjack with Meowth at the Goldenrod and Celadon Game Corners!
- Meowth reacts to every hand.
- Win four hands in a row for a special prize!
- Some say there's another deck you can find and play with in Kanto...

</details>

### Crane Game!
<details>
<summary>Show details</summary>

<img src="screenshots/32-crane-game-pokecenter.png">
<img src="screenshots/33-crane-game-carrying.png">

- Every Pokémon Center has a crane game! 10 coins buys two tries to grab a plush off the conveyor belt, with Clefairy cheering you on.
- Two plushes ride a moving belt each day, along with an item ball holding a vitamin. Each can be won once a day.
- Collect a plush of every Pokémon that doesn't already have a doll. Once you've won them all, the CRANE GAME carries vitamins instead.
- On Tuesdays the restock guy visits the Pokémon Centers. Help him pick tomorrow's plush.
- Show off your plushes in your bedroom: set them up from your PC's DECORATION > ORNAMENT menu.

</details>

### An Improved Kanto Experience
<details>
<summary>Show details</summary>

<img src="screenshots/21-pewter-museum.png">

**Returning Locations**
- **Viridian Forest** is back, ported from Yellow.
- **The Pewter Museum** is open, ported from Red and Blue: two floors of exhibits, including the Aerodactyl and Kabutops fossils.

**Livelier Routes**
- Around 40 new trainers have been added across Kanto's routes and Viridian Forest, scaling with your badges.

**A new way to travel**
- Save up your money and pick up a new moped from the Cerulean Moped Shop (see [Moped](#moped)).

</details>

### Swarm System Overhaul
<details>
<summary>Show details</summary>

<img src="screenshots/6-guild-swarm.png">
<img src="screenshots/7-swarms-on-map.png">

- Daily swarms are announced via the radio on station 6.0, the Collection Guild's swarm report. Kanto swarms start after beating the Elite Four.
- Strange looking Pokémon potentially from the past?
- Swarms with higher chances to have alternate shiny colors.
- Team Rocket's Pokémon, left behind as you complete the story, swarm the routes. They all know Thief and Frustration, and they don't like you: one holding nothing can steal your Pokémon's item, which you only get back by catching it. Caught, they start with no happiness, so their Frustration hits hard; a Friend Ball only brings them up to 100. The Electrodes in the Rocket hideout start with no happiness too.
- Up to four swarms can be going at once: Arnie's and Anthony's phone calls still start theirs (Yanma on Route 35, Dunsparce in Dark Cave), and a new radio station picks two more every day: one it announces from midnight until 5 PM, and one from 5 PM until midnight. Each starts when you hear it.
- Swarms end at midnight.
- The radio won't announce the same swarm as either of the last two days you played.
- A swarm takes over about 60% of a route's grass or surf encounters, at the route's own levels.
- Heightened shiny chance (see [What are the shiny rates?](#what-are-the-shiny-rates)).
- Swarm Pokémon replace some overworld Pokémon on the route. Battle one and all of the route's wandering Pokémon are rolled again, to increase the chance of finding shinies.
- Active swarms are marked on the Pokégear map and the Fly map. When icons share a spot, they take turns showing.

</details>

### Roaming Legendaries
<details>
<summary>Show details</summary>

<img src="screenshots/12-overworld-beasts.png">

- Roaming legendaries appear in the overworld now instead of in the grass.
- The location of the roaming legendaries can be tracked on the Pokégear map immediately after the Burned Tower event.
- A roaming legendary stays put while you're on its route, so you can walk up to it. It only moves on when you leave, or after you battle it.
- If you knock out Raikou or Entei, it will start roaming again after your next Elite Four win.
- Check [What are the shiny rates?](#what-are-the-shiny-rates) for updates to shiny mechanics surrounding the roaming legendaries.

</details>

### Cosmetic Forms
<details>
<summary>Show details</summary>

<img src="screenshots/25-cosmetic-form-flying-pika.png">
<img src="screenshots/26-cosmetic-form-xl-magikarp.png">

- Many Pokémon have new cosmetic forms - see [spoilers.md](spoilers.md) for where to find some of them.
- *Note:* Some forms will have a symbol that displays on the battle and stats screen to indicate that they're different. Not all forms will have this.

</details>

### Red/Blue Pokémon
<details>
<summary>Show details</summary>

<img src="screenshots/24-rb-mon-stats.png">

Red/Blue and beta forms play like they came from Red and Blue - one special stat, no gender.
- Any wild Pokémon that has a Red/Blue or beta form has a 1 in 32 chance of being that form.
- To see how breeding works with Red/Blue Pokémon, see [spoilers.md](spoilers.md#breeding-redblue-pokémon).

</details>

### Hidden Power System Overhaul
<details>
<summary>Show details</summary>

<img src="screenshots/14-hidden-power-stats.png">
<img src="screenshots/unown-type.png">

- Every Pokémon's Hidden Power attack power can be increased via various methods. The attack power starts at **20** and caps at **70**. Unown cap at **120**.
- Every 256 steps, while an Unown is in the party, a Pokémon's Hidden Power attack power can go up:
  - Each Pokémon in the party, has a chance to increase their power
  - Pokémon holding a new item, the **GLYPH SHARD**, get an extra chance. The GLYPH SHARD does nothing without an Unown in the party.
    - The GLYPH SHARD can be found as a rare item on wild Unown.
- **Unown are the type of their Hidden Power**, so their Hidden Power gets STAB. The Pokédex lists Unown's type as ???.
- Hidden Power can be Physical or Special, depending on which of its user's stats is higher (no longer dependent on type).
- **The Shaman**: based on the TCG card art for Desert Shaman illustrated by Kagemaru Himeno.
  - She unlocks a 4th stats page showing each Pokémon's Hidden Power type, power, whether it's Physical or Special, and its level. A star marks a maxed-out Hidden Power.
  - She gives you your first GLYPH SHARD.
  - She teaches Hidden Power for free, any time.

</details>

### The Open League
<details>
<summary>Show details</summary>

<img src="screenshots/19-open-league-erika.png">
<img src="screenshots/20-5-color-brock.png">

- Once you hold all 16 badges, the Elite Four opens up: every run is a new, random lineup of four Elite Four members and a Champion.
- The lineup is drawn from the Elite Four, the Johto and Kanto Gym Leaders, Lorelei and Agatha from Red and Blue, and a few surprises.
- Kanto Gym Leaders tell you they're joining right after you beat them.

</details>

### Pokégear Upgrades
<details>
<summary>Show details</summary>

<img src="screenshots/9-rematches-on-map.png">
<img src="screenshots/10-gifts-on-map.png">
<img src="screenshots/34-pokegear-ball.png">

- Press **Select** while walking around for the Select wheel, a cross of icons in the middle of the screen, and press a direction: **Up** uses your registered item, and **Left**, **Right** and **Down** open the Pokégear on its map, radio and phone cards.
- Press **Select** on the Pokégear map or the Fly map to switch what the map shows:

  | View | Shows |
  |---------|-------------------|
  | SWARMS | Active swarms and roaming legendaries |
  | REMATCH | Trainers who are ready for a rematch |
  | GIFTS | Trainers who have an item waiting for you |

- When there are more trainers than fit on screen, they take turns showing.
- Press **Start** to slide over to the other region's map, once you've visited Indigo Plateau. On the Fly map, **Left** and **Right** still work too.
- The clock card shows the time of day, where you are, and the fishing group.
- New unlockable BALL card that lets you play a Pokemon themed version of the Game & Watch classic

</details>

### Pokédex Upgrade
<details>
<summary>Show details</summary>

<img src="screenshots/27-dex-alakazam-egg-moves.png">
<img src="screenshots/28-dex-ditto-locations.png">

- The Pokédex is built on massive improvements made by Nayru.
  - See where to find a species, its evolution line, front/back/overworld pics, and more!
- Nayru's dex has been updated to...
  - Tab navigation wrapping
  - No waiting for animations/cries before moving
  - Show the forms and alternate shinies you've caught
- Press **Select** on a Pokémon's pic to switch between its normal, shiny and alternate shiny colors.
- Pick the color of the Pokédex's frame.

</details>

### Party Menu Upgrades
<details>
<summary>Show details</summary>

- **POKéDEX** opens a party member's Pokédex entry in its own form.
- On **STATS**, press **A** on the moves page to read a move's details or reorder moves.
- **ITEM → MOVE** passes a held item to another party member, or swaps the two.
- **FLY** appears for any Pokémon that can learn it, with HM02 in the pack.

</details>

### Phone Upgrades
<details>
<summary>Show details</summary>

- No more full phone: you can register every trainer who offers you their number.
- Trainers offer their number right after you beat them.
- Answer or decline calls: press **A** to answer, **B** to decline. Mom, Prof. Oak, Bill and Prof. Elm can't be declined.
- Fewer filler calls: trainers are more likely to call about a rematch or a gift.
- A trainer with a rematch or gift waiting won't call again until you go see them.
- Call a trainer on their rematch day, at any time, to set up a rematch. On that day a VS icon shows next to their name in your contacts until you call.
- A rematch team follows how far you've got in the story (fly points, the Radio Tower, the Elite Four, Kanto's power), not how many times you've beaten the trainer.

</details>

### Pokémon don't need to learn HM moves
<details>
<summary>Show details</summary>

- You can use an HM outside of battle if a Pokémon in your party can learn it, as long as you have the HM in your bag. It doesn't have to know the move.
- Rock Smash works the same way once you've received its TM, even if you've since taught it.
- Headbutt still has to be known.
- More Pokémon can learn the HMs, Rock Smash and Headbutt, following Polished Crystal's and Sour Crystal's learnsets. For example, Zubat and Golbat can learn Fly.
- HM moves can be forgotten like any other move, and Pokémon that know them can be released.
- Fly from the Pokégear map: press **A** on a town you've visited. The Pokémon that would fly is shown on the town.
- In a dark area, press **A** to prompt Flash.

</details>

### Daily Events
<details>
<summary>Show details</summary>

<img src="screenshots/31-mystery-island.png">

- The Bug Catching Contest now appears on Sundays as well (on top of Tuesdays, Thursdays, and Saturdays).
- A Sailor in Cianwood will take you to a mystery island once a day, where you can find new places to explore, rare Pokémon, and more.
- Twice a day, find rare variants in swarms by tuning into radio channel 6.0.
- Mystery Gift with various NPCs once per day for rare items.

</details>

### Trainer Color
<details>
<summary>Show details</summary>

<img src="screenshots/30-trainer-color.png">

- Pick the color of your clothes at the beginning of your journey: red, blue, or green.
- Purchase more colors from the Stylist in the Goldenrod Underground. The colors she sells change daily, and she'll let you switch between colors you own for free.

</details>

### Moped
<details>
<summary>Show details</summary>

<img src="screenshots/29-moped.png">

- Buy the MOPED, a new key item, at the Moped Shop in Cerulean City.
- It builds up to the Bicycle's speed, and goes faster still while you hold **B**.
- Totodile's theme from Pokémon Puzzle Challenge plays while you ride.
- Cycling Road has new ledges and moved trainers to make the ride more fun.

</details>

### Mystery Gift Overhaul
<details>
<summary>Show details</summary>

<img src="screenshots/mystery-gift.png">

- Improved rarity distribution - uncommon, rare, and super rare items appear more often.
- Upgraded rewards - all evolution items can be obtained by Mystery Gifting with NPCs.
- Locations
  - Carrie (Goldenrod Dept. Store 1F)
  - Kim (Blackthorn City)
  - Charlie (Silph Co. 1F)
- Limit once per day, per NPC.
- Items go straight to your PACK instead of to the Pokecenter 2F guy.

</details>

### Breeding Upgrades
<details>
<summary>Show details</summary>

<img src="screenshots/16-daycare-outside-fence.png">
<img src="screenshots/17-egg-follower.png">

- Fewer step cycles required to hatch eggs.
- Updated "hatching soon" and egg animation logic to scale down with the lower overall cycles.
- Eggs have blue spots when shiny.
- Eggs that contain Pokemon that hatch from the Odd Egg and Togepi have their own pattern.
- The Day-Care Man stands outside the fence when an egg is ready.
- Hatched Pokémon show a Poké Ball as the ball they were caught in.
- Updated the Route 34 map to remove the grass patch in the egg hatching path.
- The Odd Egg holds a beta baby: Smoochum, Magby, Elekid and Tyrogue are each twice as likely as Pichu, Cleffa and Igglybuff.
- Removed the trainer ID penalty (same trainer IDs no longer reduce egg generation chance).
- Simplified and improved egg generation rates:

  | Pokémon Pairing | Egg Generation Chance |
  |-----------------|-----------------------|
  | Same species | 50% |
  | Different species | 25% |

</details>

### Type Rebalance
<details>
<summary>Show details</summary>

- Dark-type moves are now Physical.
- Ghost-type moves are now Special.
- Dragon-type moves are now Physical.

</details>

### Scaling Marts
<details>
<summary>Show details</summary>

- Town Poké Marts sell better stock as you earn badges (new stock at 2, 4, 6, and 8 badges), so going back to an early town doesn't mean worse shopping.
- A few towns keep a specialty item: Charcoal in Azalea, Surf Mail in Olivine and Cerulean, LiteBlueMail in Vermilion.
- Blackthorn's mart, the department stores, and specialty shops keep fixed stock; Blackthorn and the department stores sell TMs.

</details>

### Scaling Trainers/Wild Pokémon
<details>
<summary>Show details</summary>

- Some routes have scaling trainers and/or scaling Pokémon to make sure they're the right level based on your badge count
- Scaled trainer Pokémon evolve to fit their level (a Geodude early, a Golem late); wild ones keep their species.
- In Kanto, the gym leaders, the gym and route trainers, and your rival at Mt. Moon all scale with your badges, so you can take Kanto's gyms in any order.

</details>

### Simplified Headbutt Trees
<details>
<summary>Show details</summary>

- Headbutting a headbutt tree always results in a Pokémon appearing.
- Each area type has one encounter table instead of a common and uncommon table.

</details>

### Misc.
<details>
<summary>Show details</summary>

- Kurt makes Apricorn balls instantly, and can make several at once.
- You can swap the Pokeball that a Pokemon is kept in by selecting "USE" from the item menu while in the overworld.
- When nothing bites, you're asked "Fish again?" so you can recast without reopening the bag.
- When a Repel wears off and you have another of the same kind, you're asked whether to use another.
- Legendaries and one-of-a-kind Pokémon you knock out or run from come back after you beat the Elite Four. One you catch never comes back.
- Turn around after healing in the Pokémon Center so you don't accidentally heal again.
- Healing at a Pokémon Center is faster: shorter pauses, and the balls go onto the machine three times as fast.
- Gyms have a nurse and a Chansey by the entrance to heal your team, and a Chansey stands beside the nurse in every Pokémon Center.
- Turn on AUTO RUN in the Options to run without holding **B** (hold **B** to walk).
- The Start menu shows where you are, any swarm on your route and your money (START INFO in the Options).
- TMs and HMs name their move: TM08 ROCK SMASH.
- An EXP. ALL option (off by default) shares battle experience with the whole team: the Pokémon that fought split their experience as usual, the rest of the healthy team splits an equal amount between them (a Pokémon holding an Exp. Share gets what each fighter got instead), and all of them gain EVs.
- Minor update to Goldenrod's layout so it's easier to get to the underground and the bike shop.
- The Bug Catching Contest is rebalanced, and includes overworld encounters.
- Happiness
  - Happiness goes up by 2 points every other step cycle instead of 1.
  - Leveling up, haircuts, Daisy's grooming, and battling Gym Leaders give more happiness.
- Simplified the clock reset
  - Hold **Down + B + Select** at the title screen, then confirm.
- Text speed defaults to FAST, and there's a new INSTANT speed.
- The ball that a Pokémon is caught in is displayed on the stats screen.
- Only roaming legendaries flee wild battles.
- Trainers' Pokémon use Return and Frustration at full power, as they do Hidden Power.
- Level-up moves from Red, Blue and Yellow that were missing are back.
- The Move Deleter in Blackthorn is now a Move Reminder: he teaches a Pokémon a level-up move it has already reached, including moves only its earlier evolutions learn.
- Songs from the Pokémon Trading Card Game play in Ilex Forest and Apricorn Forest's clearing.
- Wild Pokémon are more likely to hold items:

  | Common Item | Rare Item |
  |----------------|-------------------|
  | **40%** *(+17%)* | **10%** *(+8%)* |

</details>

---

## Goals
- A larger variety of forms and swarms
- A larger variety of Mystery Islands to visit on a daily basis
- A larger variety of trainers in the Open League
- Enhanced tilesets and sprites
- A large assortment of new systems and QOL improvements

---

## FAQ

### How do I patch the game?

1. Download `crystal-crunch-<version>.bps` from the [latest release](https://github.com/joseph-bayer/crystal-crunch/releases/latest).
2. You need your own unmodified **Pokémon Crystal (USA, Europe) (Rev 1)** ROM, also called version 1.1. Its SHA1 is `f2f52230b536214ef7c9924f483392993e226cfb`.
3. Open [ROM Patcher JS](https://www.marcrobledo.com/RomPatcher.js/) in your browser. It works on a computer or a phone, with nothing to install. Choose your ROM, then the `.bps`, and click **Apply patch**. It saves the patched game as a new `.gbc` file.
4. Load the patched `.gbc` in an emulator (see below).

If the patcher says the ROM is wrong, it's a different version (such as 1.0) or it has been modified.

The release's `.patch` file is a 3DS Virtual Console patch for trading and battling over Wi-Fi. Bundle it with your patched `.gbc` into a `.cia` using [poke-cia](https://github.com/vulcandth/poke-cia).

### Which emulator should I use?

This hack relies on the Game Boy Color's real-time clock (daily swarms, Mystery Gift, the Bug Catching Contest) and its double-speed mode, so use an accurate emulator.

**Recommended**
- **PC:** [BGB](https://bgb.bircd.org/), [SameBoy](https://sameboy.github.io/) or [mGBA](https://mgba.io/)
- **Android:** RetroArch with the SameBoy, mGBA or Gambatte core (not the VBA-M core)
- **iOS:** [SameBoy](https://sameboy.github.io/)

**Avoid**
- **VBA / VBA-M**: inaccurate and known to break modern hacks
- **MyOldBoy** (Android): doesn't handle the real-time clock correctly
- **Goomba Color** (GBA flash carts): can't run Crystal

If you hit a bug, please mention which emulator you're using when you report it.

### What are the shiny rates?
<details>
<summary>Show details</summary>

- Shiny Pokémon are no longer tied to specific DV spreads.
  - Unown can be shiny in any form - not just "I" and "V".
  - You can get shinies that are super weak, super strong, and everywhere in between.
- A shiny symbol appears below the Pokémon's name when it's shiny.
- Eggs are blue when shiny.
- Standard odds **1/8192**
- Gift Pokémon **1/512**, the Togepi egg from Elm's aide included
- Swarm Pokémon **1/512**
- Pokémon wandering in the overworld **1/2048**
  - The last 5 shinies that appear among wandering Pokémon are remembered, including swarm and population shinies (Hidden Grove, the Ruins of Alph Inner Chamber). Leave and come back, battle something else nearby, or save and quit, and the shiny is still there until you battle it. A shiny in the Bug Catching Contest lasts until the contest ends.
- Starters
  - In Elm's lab the three starters stand on the table. All three are rolled at once when you walk in, at **1/512** each, and are visibly shiny. Save before entering to hunt for a shiny starter!
- Bug Catching Contest **1/512**
- Alternate shinies: when a Pokémon has been determined to be shiny, there is a 1/5 chance it will be an alternate shiny instead.
- Celebi **1/512**, rolled just before it appears at the Ilex Forest shrine, so a shiny Celebi is shiny in the scene before the battle too.
- Odd Egg **9/64** (about 14%, as in the original Crystal), never an alternate shiny
- Eggs

  | Parent Shininess | Odds |
  |------------------|------------|
  | No shiny parents | **1/4096** |
  | One shiny parent | **1/64** |
  | Two shiny parents | **1/32** |

- Roaming legendaries
  - When the beasts are first seen in the Burned Tower, they will each have a **1/512** chance of appearing as shiny (and will remain shiny as they roam). This makes them soft-resettable all at the same time.
  - After that, every time one turns up on the route you're on, it has another **1/512** chance to be shiny.
  - Once you see a shiny roaming Pokémon in the overworld, it will remain shiny for all subsequent encounters. You do not need to actually encounter it in battle for this to happen.

</details>

---

## Code Credits
- **Pret.** None of this is possible without all the work the pret community has put into the pokecrystal dissasembly.
- **Built upon the CrystalShireEngine.** CrystalShireEngine is responsible for a multitude of engine improvements, bugfixes, and quality of life improvements (including the new box system!). Please review their [README](https://github.com/fellowship-of-the-roms/CrystalShireEngine) to see all the amazing things CrystalShireEngine provides.
- **Rebalances and some features based on Crystal Legacy.** Credits: [Crystal Legacy Team](https://github.com/cRz-Shadows/Pokemon_Crystal_Legacy)
  - Trainer Teams
  - Dynamic teams for CHUCK, PRYCE, and JASMINE depending on the order you face them in
  - Wild Encounters
  - NPC Trades
  - Fossils
  - Celebi Event
  - Game Corner Prizes
  - TM shops
  - Updated Evolution methods
  - Level-up learnsets
  - TM/HM learnsets
  - Reduced hatch cycles
  - Hatch Cycles
  - Move updates
- Parts of the [Add a new party menu icon](https://github.com/pret/pokecrystal/wiki/Add-a-new-party-menu-icon) tutorial were used and modified for cosmetic form party menu/daycare overworld/box icons. Credits to [Rangi42](https://github.com/Rangi42) for writing the original tutorial and [Cherryello](https://github.com/Cherryello), [mid-kid](https://github.com/mid-kid), [aaaaaa123456789](https://github.com/aaaaaa123456789), [Idain](https://github.com/Idain), [FrenchOrange](https://github.com/FrenchOrange), [SonicRay100](https://github.com/SonicRay100), and [Brianum](https://github.com/Brianum) for their updates to it.
- Follower Pokémon code by [Vulcandth](https://github.com/vulcandth) and [AtmaBuster](https://github.com/AtmaBuster).
- The simplified clock reset follows the [Simplify the Clock Reset Procedure](https://github.com/pret/pokecrystal/wiki/Simplify-the-Clock-Reset-Procedure) tutorial by [SonicRay100](https://github.com/SonicRay100) from the pret/pokecrystal wiki.
- The Hidden Power stats page follows the [Add a fourth stats page](https://github.com/pret/pokecrystal/wiki/Add-a-fourth-stats-page) tutorial by [Rangi42](https://github.com/Rangi42) from the pret/pokecrystal wiki.
- Trainers offering their number right after battle, and rematch teams following story progress, follow the [Improve the trainer rematch system](https://github.com/pret/pokecrystal/wiki/Improve-the-trainer-rematch-system) tutorial by MajorAgnostic, with additions by DamienDoury and Grate Oracle Lewot, from the pret/pokecrystal wiki.
- Kurt making Apricorn balls instantly follows the [Kurt Makes Pokeballs Instantly](https://github.com/pret/pokecrystal/wiki/Kurt-Makes-Pokeballs-Instantly) tutorial by [Nayru62](https://github.com/Nayru62) from the pret/pokecrystal wiki (adapted from [Polished Crystal](https://github.com/Rangi42/polishedcrystal)), with the fade back in from [Sour Crystal](https://github.com/SoupPotato/sourcrystal).
- The INSTANT text speed follows the [Add a new text scrolling speed](https://github.com/pret/pokecrystal/wiki/Add-a-new-text-scrolling-speed) tutorial from the pret/pokecrystal wiki, written and edited by mid-kid, pigeon-crystal, 7Soul, SonicRay100, WinUser-Generic and wfowler1.
- **Nayru's Pokédex** by [Nayru62](https://github.com/Nayru62), from [Nayru62/pokecrystal](https://github.com/Nayru62/pokecrystal) (`8.0_Nayrus_Pokedex`) and [Nayru62/pokecrystal16](https://github.com/Nayru62/pokecrystal16) (`newbox_NayrusPokedex`), adapted to this hack: the entry screen's STAT, MOVES, AREA, EVO and PICS pages, the frame color picker and shiny toggle, and the Pokégear clock card's time of day, place and fishing group. Within it:
  - The Customizable Pokédex Color and shiny toggle tutorials by [Idain](https://github.com/Idain)
  - `Pokedex_SkipEvolutions` by [Vulcandth](https://github.com/vulcandth)
- Being asked to use another Repel when one wears off follows the [Automatically reuse Repel](https://github.com/pret/pokecrystal/wiki/Automatically-reuse-Repel) tutorial by [Rangi42](https://github.com/Rangi42) from the pret/pokecrystal wiki, with later edits by TOMsk1992 and DamienDoury, adapted for 16-bit items.

### Polished Crystal
Ported from or based on [Polished Crystal](https://github.com/Rangi42/polishedcrystal):
- Untying shininess from DVs (partially based on its implementation)
- The new shiny check algorithm
- Using HMs without knowing them, Fly from the Pokégear map, the Flash prompt and the Ilex Forest HM texts
- The unlimited phone contact list and the one-byte special phone call fix
- More Pokémon able to learn the HMs, Rock Smash and Headbutt
- Badge-scaled trainer and wild levels: the `LEVEL_FROM_BADGES` encoding and the base level per badge count
- Stat change animation code and sounds
- The random number generator (which Polished Crystal took from Pokémon Prism)
- Smoother overworld frame pacing: marking a frame that ran long so the overworld loop catches up, and VBlank running all its jobs every frame (from its "Improve overworld performance" work)
- Moving a held item between party members from the party menu (its party item swap)
- The shop's box showing how many of an item you have in your bag
- Fruit tree fruit as the tree's own object: placed on the tree by `fruittree_event`, and shown until picked by checking the tree's flag every frame

### Sour Crystal
Ported from or based on [Sour Crystal](https://github.com/SoupPotato/sourcrystal):
- Move and battle animations
  - One line isn't enough for how much work has been put into these animations. They truly make battles feel much more exciting.
- Answering or declining phone calls
- More Pokémon able to learn Rock Smash, and Zubat and Golbat able to learn Fly

## Art Credits
- **SCMidna**
  - Surfing Pikachu front sprites
- **bloodless**
  - Flying Pikachu back sprite
  - Flying Pikachu front sprites, with Kuroko Aizawa and metalflygon08
- **Kuroko Aizawa** and **metalflygon08**
  - Flying Pikachu front sprites, with bloodless
- **Sage**
  - Golbat, Arbok, Charmeleon, Charizard, Crobat, Weezing, and Electrode sprites used by Rockets. Colors modified from original.
- **Kester Henrick**
  - Blackbelt overworld sprite used for Karate Master
- **[FrenchOrange](https://github.com/FrenchOrange)**
  - Lorelei's and Agatha's trainer sprites
  - Help with the Shaman's overworld sprite
  - Juggler overworld sprite
- **MauveSea**
  - Giovanni's trainer sprite
  - DJ Mary's overworld sprite, from Polished Crystal
- **Sylvie**
  - Eusine's overworld sprite, from Polished Crystal
- **piaCRT**
  - Togepi, Pichu, Cleffa, Igglybuff, Smoochum and Magby egg sprites
- **[Nayru62](https://github.com/Nayru62)**
  - Pokédex tab, page number and symbol tiles, and the Pokégear's time of day icons, from Nayru's Pokédex
- **[Polished Crystal](https://github.com/Rangi42/polishedcrystal)**
  - Type tiles and Pokédex tiles modified from Nayru's Pokédex
  - Unown party menu icons, recolored here so a shiny Unown stands out. I could not find specific artist credits for these icons. If you made them, please let me know and I'll update this!
  - Campfire sprite and fire-pit tiles in the Shaman's cave
  - Stat change arrows
  - DJ Mary's overworld sprite, by MauveSea, and Eusine's, by Sylvie
- **[Sour Crystal](https://github.com/SoupPotato/sourcrystal)**
  - Most Pokémon party menu icons
  - New and redrawn move animation graphics
  - Most Pokémon front and back sprites, with their animations and many of their normal and shiny colors, by SoupPotato
  - The fruit trees, berry and apricorn, and the berries and apricorns on them
- **Game Freak**
  - The truck at Vermilion Port, from Pokémon Red and Blue, via [pret/pokered](https://github.com/pret/pokered)
  - The blackjack cards, from the unfinished poker game in the Spaceworld '97 Gold demo, via [pret/pokegold-spaceworld](https://github.com/pret/pokegold-spaceworld)
