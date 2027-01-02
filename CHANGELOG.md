# StoneshardMP changes

Changes go under **## Unreleased** as they're made. Pushing a version tag (`git tag v0.2.0`, `git push origin v0.2.0`)
releases them: the release workflow titles that section with the version, sets it in mod.json and publishes the zip.

## 0.8.1

- **The host sets how long a day and the long-lasting effects are** (thanks Paracehll, #106; #102, #105). New under
  Hosting in the multiplayer settings, and the same for everyone in the game:
  - "Turn multiplier mode": Auto (the default) goes by how many players are in the world; Manual uses the two sliders.
  - "Day length": how many times as many moves a day takes, 1 to 8. At 2, a move is 15 seconds instead of 30.
  - "Status length": how much longer effects of 60 turns or more last - food, prayers, medicine, drugs, vigor - so they
    keep pace with the longer day. Bleeding, burning, poison, drunkenness, withdrawal and the caravan's cooldowns stay
    as the game has them.
  Your own values come back when the session ends, or at the next start if the game was closed during one.
- **A clock over the party frames**: the time of day, with the day's progress in turns when you hover over it. "Show
  clock" turns it off.

- **Fixed: Verren, or a follower, missing from the caravan's camp for good** (#107). One saved while out of sight came
  back hidden at every visit and reload. They're now put back at their place in the camp the next time it's set up, in
  saves where it's already happened too.

- **Protocol 55**: the host's settings are a new message, so every player needs this version.

## 0.8.0

- **Swap places with another player** (thanks Paracehll, #100). Right-click a player standing next to you and choose
  "Swap", the way the game lets you swap with a character in your way. It takes a turn, as any action does, and isn't
  offered during a turn round or while either of you is talking or trading.

- **Fixed: Verren didn't take his place at Gwynnel's door in Brynn, and the main quest couldn't go on** (#104), and
  **most town NPCs stood in their plain pose instead of working, sitting or leaning** (#103). The fix for the
  Mannshire smith's crash in 0.7.0 (#86) skipped the work routine of every NPC without a work spot, which is most of
  them, and that routine is what plays the pose an NPC's spot gives it. Verren's waiting pose at the door is what the
  dialogue that opens it looks for. Now only the smiths and carpenters, whose routines walk to their spot, skip it
  when it's missing.

- **Protocol 54**: the swap is a new message, so every player needs this version.

## 0.7.1

- **StoneshardMP now needs StoneForge 1.0.** StoneForge 1.0 passes a door's change and a save's details as a single
  event object, so 0.7.0 doesn't load on it. This version uses them, and says it needs StoneForge 1.0 or later, so an
  older StoneForge reports that instead of a compile error.
- Nothing sent between games changed: 0.7.1 and 0.7.0 players can still play together.

## Unreleased

- **Other players see your skill animations as you cast.** Turning and leaning into a skill now
  update independently of the smoothing used for walking. Charged skills show both layers, and
  short flashes can appear even when their start and end arrive together. Effects animate locally
  between updates. The game groups updates and ignores late frames from a finished effect.
  **Protocol 5023:** everyone in the session needs this update.

- **Clients now see the hit flash and recoil when a spell lands**, including fully blocked hits.
  Damage, status effects and block recovery still use their existing messages.

- **Equipment dropped on death survives loot respawns.** This includes worn gear and spare equipment in
  your inventory. Once you pick it up, dropping it again by hand follows the game's normal cleanup rules.
  Other drops also follow those rules. The host's "Player item retention" setting and per-item timers have
  been removed. Older saves didn't record why an item was dropped, so existing drops follow normal cleanup.

- **Fixed: a carried light reached the others' games as a copy of its place, not the light itself - now each
  stand-in carries the game's own light effect, made there.** A stand-in's light was made from a reading of the
  carrier's live light - its place, taken mid-swing for a lantern's and hung at one fixed place for every light - and
  the effect made on the stand-in was the game's torch light for all of them, so the glow, the colour and the swing
  were the game's guesses rather than the item's own, and a lantern's light sat off its flame. Now the light goes as
  the game makes it: which of the game's on-unit light effects the carrier holds (a lantern's, a torch's, a
  candelabrum's), the place its light hangs from them at rest, the flame the effect draws, and the light's radius,
  colour and brightness; the stand-in is made to carry that same effect, and the game's own scripts hang the light,
  swing a lantern's flame and light the place from there, as they do on the carrier - nothing of the swing is measured
  or sent. Lit makes the effect on the stand-in, unlit takes it off; the body of the light - the lantern, the torch -
  is the synced look's own, as ever. A candelabrum's stand-in carries its one strongest light instead of all three
  (the game's three flames are three effects, and one place goes in the word), and a torch's light effect draws no
  flame, its flame being the look's own. The light's word in the party info names the effect and its flame now (two
  more numbers, after the place); an older word, without them, still parses - its light simply is not carried over,
  rather than carried wrong - so players of different versions can still play together.
- **A word of the caravan's storage said to a shut tab is kept, not made.** Making a tab's list whole is the
  game's rebuilding of every item of it, and the host says every tab every 15 s and on every change, however
  nobody looks in them - a client made the whole list for each saying, for tabs it never opened. Now a word
  said to a tab with no window of it open here waits, the newest of a tab's words kept (later ones replacing
  earlier), and is made into the game's list - and rendered by the game's own load of it - the breath the tab
  opens: a tab opened, or switched to, stands on the host's latest word at once, and the word asked of the host
  at the opening stands over it as ever. Nothing sent between games changed.
- **Fixed: a ghost cell in the pockets outlasting the put or the take-away that made it - the ghost check now
  runs at the end of every put and take-away of what the player carries.** The check (RepairPockets) ran
  mid-move - at the game's own putting of a thing on a cell (scr_item_attach_to_cell, forced past its
  throttle) - and a few times a second; a take-away of a thing from the pockets (dragged out, put into a
  window, dropped, sold, used up, taken off by another game's word) only gave up the thing's own cells
  (CellsUntold), and a put's check ran before the game's last breaths of the move. So a ghost the move's
  ending made - a swap's handoff, a race's word landing on the move, the game's own code running after the
  attach - stood till the next throttled look. Now the player's coming to carry an item, or an item's
  ceasing to be theirs (StoneForge's Inventory.OnAdded / OnRemoved, once a frame after the game's done with
  it), forces the check at the frame's end (RepairPockets forced, the open windows' with it): the grid
  looked over as the frame left it, whatever the move's ending made. The throttled look and the pockets'
  opening's forced one stay - the backstops for what no put or take ends. Nothing sent between games
  changed.
- **Fixed: a player's torch or lantern still didn't light the others' screens, and a light left with a unit that went
  hung in the air.** (#28.) The light a player carries is kept in the equipment slot's own effects list - the game keeps
  the effects it makes for a slot there, as it equips and lights them - not in the player's: read off the player, no
  light ever went out, and every player's torch was dark to the others. Now the three slots are read (right hand, left
  hand, belt), the strongest light going with the party info and the stand-in carrying it, as before. And a unit taken
  out quietly - a torch-bearing dark one, a player's stand-in - takes its own on-unit effects with it now, the game's
  own death taking them (scr_onUnitEffectsDestroy): the torch's flame and its light go together. The light was left
  before - its parent gone, the light grid read it at its own x / y, and it hung in mid-air where the unit stood.
- **Fixed: a follower's blows on an enemy's runic boulder never reached it.** The boulder an enemy geomancer
  raises lives on the area owner's game; the follower fights a copy of it, and their hits came off the copy's
  health alone - the owner's real boulder never learned of them, and a copy brought down was raised again whole
  from the owner's roster a moment later. Now every blow that lands on a copy is sent on to the owner as its
  figure, and the copy stands at one health till the roster carries the real object's fall back. The owner takes
  the hit off the boulder cast there - an enemy's or its own - and passes on what another follower cast to its
  caster, whose real spell takes the hit and ends as the game ends one: its dismissal, its caster's buff, and the
  roster carrying that to everyone. A copy that dies by any other hand stays dead rather than come back. The same
  for stone spikes. Nothing sent between games changed shape - the figure rides the placeables' message, a new
  kind on it that an older game leaves alone - so players of different versions can still play together.
- **Merged with the released 0.8.1's way of the host's rules.** The mod's twelve rules - the teamkill's levels, the
  container mutex, the drops' retention, the forced turns, the rounds' timeout, the two lengths and their mode, the
  shared intel, the host's sleep, the folk's simulation and the places' respawn - now travel as 0.8.1's rules packet
  does, a key and a value to each (HostSettingsPacket), off the list the settings register them in (MpSettings'
  ServerRules, read by ServerSettings): the mod's own packet and its fixed fields are gone, and the session's rules
  behave as 0.8.1's do - the host's word out as it changes, a joiner told, a client's own values kept and given back
  at the session's end. The toggles travel as 1 and 0 on the wire, read back as on and off, and the log says each
  rule in the log's word - its label and its value - where the mod's said them all in one line.
- **Protocol 5021**: the rules packet's shape is 0.8.1's, and the teleport packet (PlayerTeleportedPacket) moves off
  81 to 86 (81 is the rules packet's now); games of different protocols refuse each other, so every player needs
  this version.
- **Changed: the clock's share of a turn's time is the day's length alone now.** 0.8.1's clock gives a world turn's
  30 seconds over the day's length alone - the players in the world when the multiplier is automatic (written into
  the lengths as they come and go), the sliders' own when it's manual - where the mod's turn was 30 seconds over the
  day's length and the players together. In Manual mode a turn's time is no longer shared by the players: with three
  in the world at x2 a move passed 5 seconds of the world's time, and passes 15 now. In Automatic a player's day is
  the game's own 2880 moves, where the mod's gave each player as many as the party's count times that - at three, a
  move passed 3.3 seconds and a player's day 8640 moves, where now it's 10 seconds and the game's 2880. On our own
  the automatic mode is one whatever the slider was left at, the mode's own word.
- **Added: "Hide UI Plus clock".** The clock UI Plus puts on the bottom panel - the frame and the day strip
  it draws there - can be hidden from our settings: while it's on, UI Plus's clock is kept invisible (its own
  "Clock" setting untouched), and shown again the moment the setting is turned off; a panel rebuilt while it's
  on has its clock hidden again at once. Without UI Plus installed the setting does nothing.
- **Changed: the party clock wears the sleep panel's day strip.** The clock's face is the game's own image from
  choosing how long to sleep (s_skip_time_bg, the sprite the sleep panel draws as its background): the day's 24
  hours across the clock at their own proportions - at whole-pixel scale, the blocky pixels of pixel art and
  never fractionally blended - and moved left as the day runs, smoothly with the game's clock rather than an
  hour's jump at a time: the time it is at the box's middle, the hours before it wrapped around the seam.
  The frame is UI Plus's clock frame - the thin two-tone border, lighter corners and notched middles of its
  s_UIP_clock_outer - drawn in code at the clock's own size, and the time's digits over the strip, in white.
  The band stands a little taller than the old frame, giving the strip and its digits more room. The dark
  face under the strip stands in while the game has no such sprite.
- **Fixed: a torch lit, put out or taken by one player stayed as it was in the others.** Wall torches (o_torches) had
  no sync at all: a client's "Fire_Torch" - or taking one off the wall - changed its look in that game alone, and the
  host (and the others) went on seeing a flame the client had put out, light and all. TorchSync now follows
  the doors: every change runs through the torch's own state machine (its user event 11, which lighting, putting out,
  taking and hanging one all ride), is sent to the others there at once, and their torches run the same state machine
  to the same look - the flame, its sound and light made and unmade the game's way. The place's first player sends
  each torch as it first sees it when players come together, and a torch off screen when its change comes gets it
  when it's next on. Torches a player carries and ones lying on the ground are items, as ever - each player's own,
  or the place's loot.
- **Protocol 5020**: the torch is a new message, so every player needs this version.
- **Fixed: with teamkill on, a skill that designates a target couldn't pick another player.** CombatSync's click gate
  put Unbreakable back on a stand-in whenever the game's attack-select mode wasn't held, and the game runs its mouse
  events before the step that resolves a click - so the very click aiming a skill at the stand-in set the flag the
  skill's own use event refuses an Unbreakable target by (`o_skill_Other_11`), and the designation was turned down
  that same frame. PlayerManager clears the flag a step later, in the stand-in's own step, which the camera's step -
  the one that runs the click - is made before, so the clear landed too late to help. A skill already armed with
  teamkill on now leaves the stand-in breakable for that click: it designates the skill's target rather than swinging
  at them - `o_enemy`'s Mouse_4 and Mouse_5 both exit on skill_activate, so no blow lands - and the skill resolves,
  its damage sent to their game as ever. Teamkill off still refuses the designation, as it always did.
- **Fixed: a magic shell's block - a fireball, a lightning bolt - left the blocked player's block power untouched.**
  A magic shell's landing (`o_shell_damage`) rolls the target's block itself (`scr_attack_shot_block_chance`) and
  `scr_skill_damage` carries the target's Block_Power into scr_damage_calculation, where the block's spending happens -
  never an attack's block result (`scr_attack_result_block`), so the block sync never saw it: the spending stayed on
  the stand-in in the game the shell flew in, put back over at the stand-in's next step (its Block_Power is re-put from
  the player's profile every step), while the player's real character kept their whole block power - the client's
  block value untouched by a block that had spent it. FriendlyFire now hooks scr_skill_damage too (its first argument
  is the target, as the attack path's is) and measures the stand-in's Block_RecoveryStatus around it, sending what the
  block spent as ever (PlayerBlockPacket) and the player's game spending it the game's way. The spending stays
  scr_damage_calculation's own, measured and not worked out again: each damage type's reduction is min(its damage,
  k * Block_Power * its share of the whole), k = 1 for the four physical types and 0.66 for the nine magic ones, and
  the recovery comes down by round(physical reductions + magic reductions * 2) - a full magic block spends twice the
  recovery its own reductions show, the game's own doing, which the sync now carries back to its owner. Nothing sent
  between games changed.
- **Added: the dev capture says the options a talk offers, not only the money check's answer.** The money check says
  whether the pay gate answered yes; this says whether the pay option was among what the talk then offered - a talk's
  builder hands its option list to the renderer, and every list is said to the log: each option, in order, and whether
  Verren's comm1 pay (`verrenCommA03a_pc`) and wait (`verrenCommA03b_pc`) options were among them. So a missing pay
  option is told apart from a missing gate - the builder leaving it out, from the renderer dropping it. The talk's own
  builder and the condition's evaluator aren't scripts the game makes hookable, so the button list - the builder's
  work, handed to the renderer - is the closest witness there is. A hook on the game's script (declared hookable, the
  game data rebuilt with it so at the next start); nothing built or sent, and the list goes on untouched - the capture
  watches, it does not change what a talk offers.
- **Added: a dev capture on the dialogue's money check.** With the dev tools armed, every `scr_dialogue_check_money`
  made with a dialogue window up - a talk's condition, Verren's comm1 pay option's gate among them - is said to the
  log: what it was asked and what it answered, and, when the answer isn't yes, where every gold stack and moneybag
  sat and by whom it was owned at that moment. The Gold audit's snapshot is taken apart from the talk; this catches
  the check in the act, with the world as the talk saw it - and a talk's line says whether the check was made at
  all. A hook on the game's script (declared hookable, the game data rebuilt with it so at the next start); nothing
  built or sent, and the talk's own flow is untouched should a line fail.
- **Added: the dev tools' "Gold audit" button.** The Tools tab's new button says where this game's player's gold
  sits and what the caravan talk's pay check makes of it, to the log: every gold stack and moneybag and by whom
  each is owned, and the pay check's answer. That check is the one Verren's comm1 pay option's condition runs
  (`scr_dialogue_check_money` 1000): it counts gold items - loose gold whose owner is the player's inventory,
  closed moneybags owned by the inventory or a container - then puts the HUD's caches (`o_player.gold`,
  `all_money`) back as they were, so it never reads the gold the HUD shows. When the counted items and the HUD's
  cache part company - gold packed in a bag or a pack the count doesn't read, an open moneybag, or a cache left
  over from a count that isn't - the pay option hides though the HUD says 1000, and this says which of the two it
  is. A check only; nothing built or sent.
- **Added: the dev tools' "Clear comm marks" button.** The Tools tab's new button takes Verren's caravan talk's marks
  off - the two tellings (`verrenCommA00`, `verrenCommB00`), what a talk's telling sets and the trigger's counts ask
  of, the two tellings' first-talk flags (`Dialogue_FirstTalk_verren_comm1`, `Dialogue_FirstTalk_verren_comm2`),
  which the trigger and the watch ask of before a walk is made, and comm1's two A03 choice lines (the pay
  `verrenCommA03a_pc` and the wait `verrenCommA03b_pc`): the click that takes a choice line marks it complete, and a
  complete Player line is skipped by the renderer as seen once a talk holds more than one option - so the pay line,
  once taken, stays hidden on the telling after though the gold is there and the talk's builder offers it; cleared,
  the choice is the talk's to offer again. So his comm1 and comm2 talks can be told again after a test has spent
  them, the pay choice among them. Each clear is a `scr_dialogue_complete` set, shared as any mark is (QuestSync):
  one press, in any one game, clears every game's - alone, this game's own. The press says which marks were on. The
  watch picks the talk up on its next look while we stand at the camp with Verren in it.
- **Changed: the dev tools' "Caravan upgrades" check says a talk's state as it stands.** A talk told - its mark on,
  spent for good - read "not yet" with the told buried inside, and is now said told and spent; one whose counts are
  met but whose telling's first-talk flag is marked - the game's trigger and the watch both pass it by - is now said
  passed by, the flag read as they read it, so a "due" here is a due there too; and the final upgrade's cutscene's
  four gates (the quest CaravanUpgrades active, the Flagpole built, the upgrade task's progress at none left, its own
  mark `upgradeVerren06` off) are listed one by one where it's not yet. A check only; nothing built or sent.
- **Changed: the caravan's backpacks restock like their followers' other goods - one is on offer at every restock,
  where once they were bought, gone for good.** Alda's camping backpack and Leif's treasure hunter's backpack are
  each offered as a one-of-a-kind item (once that follower's loyalty is 75 or more): the buying writes its name to
  the trader's saved singular_stock, and a restock leaves a saved name out - bought once, gone for good. The
  backpacks now belong to the game's other stock, the one laid in full at every restock with no one-of-a-kind gate
  (selling_loot_object_persistence - the stock Denbrie's captain keeps his 3217 in): as soon as a follower's shop is
  set up (their user event 9, run each time a trade window opens with them, before a restock reads the lists), the
  backpack is taken out of the one-of-a-kind stock and put into that one, one at every restock (UniqueRestock).
  The buying then writes no name - it reads the one-of-a-kind list, and the backpack is out of it - so the next
  restock brings it back; names already written in an old save stay written, and unused. Each follower's loyalty 75
  stands: under it, no backpack in their shop, as ever. Nothing sent between games changed.
- **Added: the dev tools' "Caravan upgrades" button.** The Tools tab's new button checks Verren's caravan upgrades now
  and says it to the log: what's built (every upgrade key on the caravan's list, and how many of them aren't basic),
  the three shrines and which our race's is, and what that leaves open for Verren's talk - the first (four upgrades
  open, the telling untold), the second (ten open with the pigeon and the network), and the final upgrade's cutscene.
  The caravan's list is the host's, kept alike in every game, so the check reads it whole as it stands - not by the
  game's is-open, which reads false everywhere on the world map - and says where the caravan is and whether we're at
  it with Verren in it. A check only; nothing built or sent.
- **Fixed: a client's thrown item vanished where it landed.** A throw's flight shell is `o_throwed_loot` - the throw
  skill lays the item in the air at its target, and the shell takes it there - but the loot sync knew the throws by
  `o_physical_shell`, an object no game script makes any more, so the shell was never seen: the item in the air read
  as ground loot to the deciding, and a throw that landed away from the player was taken for not the owner's and not
  ours, and removed - the thrown item, gone. (A stackable item's throw - ammo among them - lays its loot by the
  throw's own hand, with no drop window ever opening for it, so every ammo a client threw vanished this way however
  near it landed.) The sync now knows the throws by their shell: an item in one of our player's `o_throwed_loot`
  shells is marked ours at the throw's resolution (o_skill_throw_item's user event 3's after - Threw) and again
  while it flies (the flight loop), and left out of the ground while it's in the air (Carried) - sent to the place's
  owner as our drop, made there, and bound when it comes back. The retention's own shell checks (IsOurDrop, and the
  clean-drops tool leaving the air's items to land) ride the same shells. Nothing sent between games changed.
- **Fixed: ghost cells outlasting the move that made them - the pockets' and windows' ghost check now runs at the
  end of every move.** The check (RepairPockets) ran a few times a second and at the pockets' opening; between
  those looks a ghost cell - one reading as a gone thing's, taking no put, move or take-away - stands and blocks.
  A move ends with the game's own putting of a thing on a cell (scr_item_attach_to_cell - the drop, the swap's
  handoff, the quick-shift's and the sort's, the loader's and scr_inventory_add's alike), and that attaching's
  after now says the thing's standing over (AttachedToCell, as ever) and then looks every cell of the pockets' and
  the open windows' over once (RepairPockets, forced past its throttle): whatever the move left reading as a gone
  thing is put right the breath the thing stands. The throttled look and the opening's forced one stay - the
  backstops for what no move ends (a thing taken off by another game's word, a room's changing). Nothing sent
  between games changed.
- **Added: the gamekeeper's brew (Ranger Brew) now strengthens the whole party in multiplayer - whoever drinks it,
  everyone is strengthened by it.** The drinker's game runs the game's own use event - the brew spent, its buff made
  on the drinker, the turn taken, all as the game has them - and, once the event is done, says it on
  (GamekeepersBrewPacket); every other game then gives its own player the buff that drink made - the game's own
  making of it, its turns and the buff's own doings (its data, its turns' tick) as the game writes them. The drink's
  own doings - the item spent, the log line, the turn - stay the drinker's; what travels is the benefit alone. The
  brews are the drinker's own items, so only the one who holds one can start this. Alone, the drink is as the game
  wrote it. Protocol 5019, so every player needs this version.
- **Fixed: Verren's caravan talk - the Communications branch of his caravan hub - never opening in a shared world.**
  The talk is the game's one-time cutscene (Verren walking over to the player, the conversation that follows), and
  its trigger runs once, only in the game that bought the upgrade, where the caravan's rebuild leaves it: a trigger
  that doesn't run there (the camp's rebuild coming up short between games), or one whose walk's ending talk is
  refused (a dialogue window open at the walk's end), leaves the talk unmade for good - and the hub's Communications
  branch waits on marks (verrenCommA00, verrenCommB05) only that conversation's telling sets. The camp is now looked
  over while Verren stands in it: a talk due by the trigger's own counts (four upgrades open, or ten with the pigeon
  and the network), and unmade, is made as the game's trigger would make it - the walk's mark put off first, so the
  walk's end's cutscene stop doesn't run the trigger into a second walk, and the walk made with the talk to follow at
  its end - three times in a stay at most, then left till the camp is left and reached again. And the camp's state
  (the counts, the marks, the game's walk controller and its mark, the purchase's key) is said in the log once a stay
  while the first talk's mark is off, so a trigger that never ran, or ran on counts that weren't there, can be seen.
  Nothing sent between games changed: the talk's marks travel as they always have, and a talk made in any one game is
  everyone's.
- **Added: the dev tools' "Inventory dump" button.** The Tools tab's new button writes what this game's player carries
  - worn and in hand, as the game's save counts them (scr_save_item) - to a file of its own, one per game, beside the
  debug dump: each item and its whole data map as the game writes it (json_encode), with its name, whether it's worn
  or carried, its stack, its cell's index and its charge. A look at the items' own data - the numbers and values a
  save, or another game's word, carries - without digging through a save. Nothing sent between games changed.
- **Fixed: the caravan camp's crash as it rose reading a saved item that wasn't one of this game's ("undefined value"
  in `scr_inv_container_add` - a coop's eggs among the reads).** A container's saved items are kept by the numbers of
  their lists, and a number left over from another game - a camp saved before ItemLists made its items this game's
  own - lands, when the camp is built and the containers' items laid into them, on whatever list bears that number
  now: one too short to hold the cell the inventory reads with them (an item's element 3), and the game faulted on
  the cell's modulo. What counts as an item of this game's now asks for the elements the inventory reads - the name,
  and the container's and the cell's as real numbers - and not the name alone, so such a number is taken out as the
  containers are built and the camp rises on items that are there. Nothing sent between games changed.
- **Fixed: kill-triggered effects not firing when a player one-shots an enemy - Headshot's mana restore and crossbow
  reload among them.** A follower's blow is rolled against its copy of the owner's unit, and the copy was held at one
  health till the owner's roster said otherwise - the owner's word the one on whether it lives or dies, a copy dying
  here while its real one stood there (on its own cheat-death passive's roll) having been the desync, and the
  Destroy event's crash with it. But the game's kill checks read the target's health where the blow lands - a
  kill-rewarding skill's (o_headshot's and its kin, their `target.HP < 1` at the arrow's or the skill's resolving),
  and the passives and states a kill sets off (triumph, heroism and its kin), which o_enemy's Destroy runs for the
  last attacker when it is a player - and a copy held at one reads alive to all of them: the one-shot's rewards were
  lost with the blow that landed it, on both sides - the follower's, the copy standing at one; the owner's, the last
  attacker a follower's stand-in, no player to it, the kill block skipped. Now a blow that truly leaves the copy at
  no health - it standing above none before, and no cheat-death's hand in it (a blow its own passive held up or
  restored is still sent as one, the real unit's passive taking over on the owner) - leaves the copy dead: marked,
  the game's own checks read it dead where the blow lands and the rewards run; its death sequence (o_enemy's user
  event 6) is skipped, so it stands for the owner's word and its XP (the kill's XP still read off the copy), the
  owner's roster taking it when it says so. The follower's game runs the player-kill part of o_enemy's Destroy on it
  - the killer's kill-trigger passives and states, the killed unit as their target - and a crit death's blow_after_blow
  on the copy's step, where the blow's crit outcome has run; what the dying unit's own passives do on its death and
  the kill speeches are left to the owner's game on the real unit's death, not doubled. A copy left at no health by a
  blow no packet carries (one we couldn't attribute, a replayed attack's window, a roster going in) still stands at
  one health, the owner's word the one on it. Nothing sent between games changed.
- **Fixed: the pockets' ghost item after a spatial swap - picking an item up (the trap net among them) and swapping
  it with another in the pockets left one of them invisible while its cells stayed blocked, taking puts, moves and
  takes away for good, till the game's restart.** The swap's handoff lays the dropped item on its cell with the
  game's own attaching (scr_item_attach_to_cell), but that attaching says nothing of how the item stands:
  scr_inventory_add makes a thing seen, gives up the offsets it carried from where it was last laid and lays it on
  its cell before it attaches, while the drag's drop and the swap's handoff attach with no such saying. So an item
  carrying an offset from where it was last laid (an equipment slot's centring, a window's place) stands told in its
  cells yet drawn away from them - the cells read as its while the eye finds no item there: the ghost. The sweep's
  saying over never put it right - it stands, it is told, the cells read as theirs - so it stayed. Now every attach
  says it (AttachedToCell): the thing is made seen, the offsets from its cell given up and it is laid on its cell at
  once (SetStanding) - scr_inventory_add's saying, given for every attach alike, so what stands in a cell is drawn
  on it. And the pockets' and windows' sweeps no longer endorse a standing thing whose drawn place or seeing
  disagrees with its marked cells while its holder is open (DrawnOnCell, in RepairPockets' and RepairCells'): such a
  thing is made to stand on its cells and kept with them - the thing real and owned, only its place gone wrong - not
  destroyed. The stutter reported with the swap is not pinned to the attach's state here - the mod's own hooks and
  the turn's scripts were ruled out as its cause - but the ghost, the lasting harm, is put right at the attach and
  caught by the sweep if it ever stands. Nothing sent between games changed.
- **Fixed: the dodge pinned at its floor - Pathfinder's marks stacking on the character, one per meeting.** The
  survival passive's Pathfinder's mark (o_db_trailblazer) is a permanent marker the game puts on a tracked enemy:
  -5 EVS and +5% damage taken per stack, never expiring, and nothing dedupes it when it lands. The game's hearing
  and Pathfinder code marks anything is_player does not know, and a player's stand-in is an o_enemy child that
  is_player does not know: out of vision and within sight, a stand-in takes the mark like any enemy - and the mark
  is forwarded to the real player, permanent, one stack per meeting, per room change, per re-meeting. Nineteen such
  stacks took the buffs' EVS share to -100 and left the dodge at its floor (-25), with +95% damage taken to match.
  The mark is no longer sent off a stand-in (SendPlayerEffect keeps it off, as it does the darkness), and no longer
  taken on receipt either - so a host on an older build still cannot stack it on us. The stand-in keeps what the
  game's own code put on it (a stand-in's stats are its owner's game's alone); nothing sent between games changed.
- The debug dump (Ctrl+Shift+D) has an EVS line: where the character sheet's dodge comes from - the live EVS and the
  sheet's reading of it, the character's base (bEVS; a "-" when a save never had the key, which the load path doesn't
  backfill), the buffs' merged share and the agility bonus - and every EVS source the game recorded for its last
  recalculation (buffs, attitudes, passives, perks and gear alike), which state or item puts the dodge where it is.
- **Fixed: a follower's placed traps staying with it - never reaching the place's owner.** A follower tells the
  owner of its traps as it sets, re-arms, disarms or picks them up, and the owner's list - the real ones - goes
  to all there; but the follower's telling waited on that list first: a follower that never saw one said nothing
  at all. The owner sends its list when its view of the place or its own traps change - a follower's own view
  cleared (a room's changing, a moment's missed sight of the owner) needn't change either, so the list never
  came again: the follower's traps stayed with it, unsent, for the place's whole stay - and one set in the
  moment before the owner's first list arrived was taken away again when it did (the follower's own copy, not
  in it and not yet told). A follower now tells its own changes whether or not it has seen the owner's list:
  the owner's copy is made from the telling. And a change of theirs the owner can't take - a role disagreed, a
  place moved on - is said, now and then, why. Nothing sent between games changed.
- **Fixed: the priest appearing and disappearing in the ritual's circle - the village routine's
  hide-and-show, run against the ritual's own word every turn of the ritual.** The traces settled
  it: not the sharing's (it came back on the host alone), but the game's own logic against itself.
  The priest's floor's word (current_floor, in his tile's data) and his counter (myfloor_counter)
  disagree through the ritual - the routine's transfer moves the word between its hide and its
  show, over next_floor and the floor chain - and every disagreement hides him (off the map,
  flattened, into "transition") and every agreement shows him again, turn after turn, while his
  ritual's word (his Alarm_5's ritual branch) asks for him shown at the circle, his floor S1, on
  his way to work. The routine's hide is now skipped for him while the ritual is on
  (BlackTabletRitualGuard): he stands in the circle as the ritual asks, the transfer counts on its
  own behind him, the night ritual's own staging is left to the game, and the traces stay to say of
  every skip. Nothing sent between games changed.
- **Fixed: the BlackTablet ritual's quest steps written twice over - the same PrepareRitual and FirstWave
  values from both games every turn - and a follower's ritual controller running its own copy of the
  ritual's logic.** The ritual's turn tick (o_BlackTablet_ritual_controller's Other_12) writes the wave's
  quest steps, advances the wave tile, spawns the next wave and the last zombies, and feeds the
  graveyard's upkeep - and it runs in every game that has it, follower's included: its writes repeat
  the owner's, and the waves it spawns locally are copies the owner's roster has no room for, taken
  away again (AreaUnits' Tidy). A place has one owner (AreaOwnership), and what its game produces -
  quest steps, wave tiles, units - is shared; so the follower's controller stays quiet now, its tick
  and its wave alarm skipped while it follows (BlackTabletRitualGuard). Nothing sent between games
  changed.
- **Added: the priest going missing mid-ritual - appearing and disappearing in the circle - traced.** The
  flicker came back on a game with no followers in it at all (the host alone), so what's suspected is the
  game's own logic against itself, and the traces now speak in every game, not only a shared one: the
  priest's whole life is told as it goes - his making and his ending, his check's running mid-ritual, and
  every flip of his hidden mark, the game's one way of showing and hiding a unit - each with his state at
  the moment: where he stands, whether he's shown, what he's doing, and the two floor words set against
  each other, the ritual's saying S1 while his list of floors says H1, every floor-sync'd part of the game
  hiding him for the mismatch (BlackTabletRitualGuard). The ways he can go in a shared world stay traced
  too: his leaving the owner's scanned enemies (AreaUnits' roster trace), the quest's kill_npcs (the
  ritual's failure), and the owner finding no priest at all mid-ritual.
- **Fixed: the road-side chapel's ambush still stalling a client at the crossbow step - its own copy of the
  cutscene's dialogue waiting on the priest's bolt that only the host's priest fires, every input held, the
  bandits passive, the turn never coming.** The cutscene's stop is the bolt's doing mid-dialogue - told
  before a client's copy has reached the cutscene, and a client's own start then spends the skip that word
  earned (CutsceneReleaseSync's). Now the dialogue's end is the word: any game whose dialogue is destroyed
  with its end set - any conversation run to its end; a listener's or a yielded window is retired with the
  end unset, and one closed mid-conversation never sets it - tells everyone the dialogue's root
  (DialogueEndedPacket), and a game the word reaches for a cutscene dialogue whose end is known - the
  chapel's - stops the cutscene on it, closes its own window of that dialogue quietly (no turn spent on the
  close, the camera back on the player), and enters the battle the story ends in: the game's own bandit_agro
  over its own bandits - the script's object indices find them here as they do in the talker's game - the
  chapel's duelist on the priest's side (DialogueEndSync). The bolt's kill is left to the talker's game and
  the units' sharing, not repeated here. Protocol 5018, so every player needs this version.
- **Fixed: a client left stuck in a cutscene, unable to leave it - every input held, the turn never coming -
  while the player whose dialogue was running it had long moved on.** A story cutscene runs where its dialogue
  runs: the talker's game, whose answers move it on. But its steps are shared story (Gwynel's house's among
  them), so every game in the place replays them and starts its own copy of the cutscene, stopped there by the
  same local doing the talker's is - an NPC's walk arriving, an animation's end, a dialogue's sequence
  finishing. Where that doing doesn't come to it - the walk's NPC not there to walk, the stopper gone with what
  it waited on - the client sat cutscene-bound for the room's whole stay while the talker's scene had ended.
  Now the talker's end is the word: a cutscene our own game's story started - not one another's shared step is
  replaying - ending is told to everyone (CutsceneReleasePacket), and every game it reaches releases the
  cutscene on it: the game's own stop, its controller's stop event running whole, the camera back on the player
  (CutsceneReleaseSync); one the game is already putting right itself - a sleep's own, flagged for its recovery -
  is left to it, and where no cutscene is on, the word finds nothing to do. The word stands after the scene:
  players not yet in the cutscene when it goes - a shared step applied late, a story's later cutscene step
  replayed after the scene ended - skip the cutscene such a replay would start, the step's own doing going on
  without the controller's start holding every input. Protocol 5016, so every player needs this version.
- **Leif's Personal Training now trains the whole party in multiplayer - whoever pays him, everyone is trained,
  each for the training their own setting names.** A new local setting under Player ("Leif's training": strength,
  endurance, agility - the default, or precision) says which of the game's four trainings a player takes; in a
  shared world the type the dialogue's choice named gives way to it, for the payer and the others alike. The
  payer's game runs the game's own script - its money, the perk's cooldown and Leif's gift spent as the game has
  them - and says it on (LeifTrainingPacket, whether Leif's gift was up: its one and a half on the training's
  experience and its length, for everyone); every other game then does the training over for itself - the
  experience as the game gives it at that player's own level, the effect, the log line and the training's count as
  the script writes them. The cooldown and the gift are the caravan's shared state, so only the payer's game sets
  them. Alone, the perk is as the game wrote it. An older version here doesn't know the training's word and stays
  untrained by another's payment.
- **Fixed: the loot a client rolled by opening a chest first being overwritten by another's - most seen with the
  host or another player opening the same chest a breath or two later, the client's own roll answered with the
  taken one and its open window made over with the other's loot.** The one first opening a container nobody has
  opened claims its roll from the host (RollRequest) and rolls it in their own game, saying what the window opened
  with back to the host (RollResult) for the host to take as the chest's one roll. But the claim stood but half
  the asker's wait - 2 s of the 4 s - before another hand could claim it anew and have its own roll taken over
  it, however the first opener's roll was still on its way (a laggy or heavy game says its roll seconds after the
  grant): the first opener's roll then came after the chest's was taken and was answered with the taken one, and
  their window - still standing exactly as it rolled - was made over with the other's loot. The claim now stands
  twice the asker's wait (RollClaimMs), longer than any roll it stands for takes under any lag, so the roll of
  the one who first opened is always the one the host takes and says to everyone, and a hand denied it waits on
  that roll as any asker has. And a hand that leaves has its claims dropped as it goes, so a chest whose
  claimant quit frees at once for the next to claim, rather than standing out the claim's time. Nothing sent
  between games changed.
- **Fixed: the caravan storage's tab in a trader's window opened a client's window of the storage only to have it
  shut at once.** The storage is one, and a client holds a session with the host before it uses it: as a trade or a
  storage window comes up it asks for all four tabs, and till the host has answered every one no window of the
  storage stays open here. The camp's storage's press waited on that answer - its window not made till the host had
  spoken, and made as it does when the word came. But the storage's tab in a trader's window - the second of the
  trade window's category tabs - made its window itself, past that waiting: the window stood a moment and the
  client's next tick shut it, the tab left turned to the storage with nothing to look in, and no window made for it
  afterwards when the host's word came. The tab's press waits like the camp's storage's now: no window made till the
  host has answered, and made as it does the moment the word comes, the trade window still open on that tab. And
  under the mutex lock the storage stays shut there too while another player looks in it, as the camp's storage's
  press does. Nothing sent between games changed.
- **Fixed: dungeon floors coming back with foes in multiplayer - most seen after a client rejoined and the
  party changed floors.** A client coming into the host's world emptied the location states it had just
  loaded with the host's save (the clearing meant for the world-map tiles of the world it played alone),
  leaving it stateless for every floor but what the host's copy trickled back: the word for the floor it
  stands in is refused (LocationStore keeps ours), words arriving between rooms are dropped, and a floor
  entered before its word arrives has nothing. A floor entered stateless opens the game's own rebuild gate
  (flag 1 answers true with no preset data) - the enemy spawner runs, the cleared floor comes back with
  foes, which area unit sync then spreads and both games' floor saves keep. The client now keeps the
  location states it loaded with - the host's world's own, as it stood when it was let in - and the host's
  copy tops them up instead of being all it has. Solo never had a copy or a clearing, which is why it never
  showed this.
- **Added: a trace of a dungeon floor's rebuild, for the log (DungeonTrace).** A floor a party cleared coming
  back with foes is a question of which state each game built its floor from, so the game now says, to its own
  bridge log: the rebuild gate's answer for every dungeon floor (flag 1 - whether its enemies spawn afresh -
  together with what the game's saved state for that floor holds: none, or its flags and whether it has
  entities), the enemy spawner running, a floor's flag 1 being set or unset or every flag cleared, and - in
  the world sync - what each game saves as it leaves a floor (sent, left to the owner's as a follower, or
  nothing to send) and what it drops of another's state while it's still standing in that floor. Each game
  says its own; the party's bridge logs read together show where the states diverged. Pure watching - every
  call runs on as the game made it, and nothing sent between games changed.
- **Ground loot's packets are built off the game's thread now.** Where players share a place, its owner sends the
  others snapshots of, and changes to, the ground loot: building each one's JSON, compressing it and encoding the
  packet used to take the game's thread every few frames. A worker thread does that building now - "Build loot
  packets off-thread" on the MP settings page (Player section), on by default; off, it's built on the game's thread
  as before. The game's thread only captures the loot's state and sends what comes back. Nothing sent between
  games changed: these and 0.7.1 play together.
- **Fixed: an enemy moving at the same time as a player could end up standing on them, the two drawn on one tile -
  on the host's end only; the player's own end looked right.** The host draws another player as a stand-in put where
  their state says (a moment behind, for a steady walk), and only onto a cell nothing stands on - taking one would
  overwrite the unit in the position grid, and the game crashes on it. An enemy and a player moving at the same time
  race onto one cell: the enemy's step reads the position grid as it walks, and the stand-in's cell hadn't caught up
  with where its player was yet - the state still in flight, or the enemy on the cell all along while the player's
  copy of it lagged - so the cell read free and the enemy stepped on. The stand-in, drawn where its player is,
  couldn't take the cell the enemy was on, so it stayed registered where it was while the two were drawn on one
  tile, until one of them moved. The player's end never shows it: there the owner's units are copies held off our
  player's cell (AreaUnits), put there once it's free. Now an area unit found standing on the cell a stand-in is
  drawn on is pushed off to the free cell nearest it, as the game pushes an NPC off a tile taken from under it
  (scr_unit_push_from_tile), and the stand-in takes the cell once it's free (PlayerManager). Other players'
  stand-ins are left where they are - players settling a shared cell is StepAside's and Yield's - and our own
  player is never pushed. Nothing sent between games changed.

- **Changed: the caravan's prayer altar is each player's own race's, and stands only once it's built.** The camp's
  loader draws one shrine - the first open in the game's order, human before dwarf before elf - and the mod answered
  those asks with the player's own race's shrine only when it was built, leaving the game's choice otherwise: an elf
  without a shrine at a camp with a human one still had the human's altar to pray at. Now the asks are answered by
  race alone: the player's own shrine if it's built, and no altar at all if it isn't (ShrineSync).
- **New: building your race's shrine tells the host at once (ShrineBuildPacket).** The shrine upgrade is bought in the
  player's own game, and the camp is rebuilt the moment it is - before the caravan's state has made its round through
  the host, so the rebuilt camp could come up without the new altar. The builder now asks the host to count the
  shrine built as it buys it: the host's caravan upgrades list gets it, its word (ShrineStatePacket) goes out to
  everyone, and the camp being rebuilt has the altar (ShrineSync). Protocol 5015, so every player needs this version.
- **Added: opening the world map reconciles the explored land between the games.** Whoever opens the world map - the
  map button's, the journal's, a cart ride's cutscene's (MapFogSync watches o_globalmap open, an opening said once) -
  sends its whole explored map, fog and paper alike, as one packet (MapSyncPacket) for the others to check against:
  each side puts on the tiles the other has and it lacks, so a gap a dropped moment left - a room loading, a lost
  packet - is filled the moment either player looks at their map, instead of waiting for someone to join or leave.
  The host answers with its own whole map to the one who asked: every delta's destination, everyone's exploration put
  together, so the opener's map is completed with all of it too, and the answer never comes back from a client (its
  grid a subset of the host's - and an answer answered, round and round). Merging only adds: a tile already uncovered
  or charted is left be. One packet id is new (110); an older build drops it with a log line and nothing else changes,
  so a mismatched game keeps playing - without the reconciliation.
- **Fixed: exploring reached the others' world maps only when someone came or went, not as it happened** (the
  sharing #46 added). The game uncovers the land as its rooms load: the room's controller - among the room's first
  instances - uncovers the cell walked into (scr_globalmapFogUpdate from o_controller's create), a moment the player
  instance isn't there yet (the same moment SharedWorld's tile words met once: TileApply). The sharing waited on
  that presence: tiles uncovered in it were not collected, what was collected was dropped at the tick while the game
  wasn't up, and another game's tiles arriving in the same moment were turned away at the door - and a sender sends
  what it uncovered once, the whole grid going again only when the players in the world change, so what was missed
  stayed missed: a player walking new land saw it on their own map while the others' stayed covered, until someone
  joined or left. Now a tile is collected on the shared session and the world's map being there alone (MapFogSync),
  not the player's presence; what's queued waits for the room's first tick after instead of being dropped in the
  moment between; and another game's tiles arriving while ours is in that moment are kept and put on the map once it
  is - the paper map's kept the same way, and a game's own script stopping on a tile no longer takes the rest of the
  packet with it. Nothing sent between games changed.
- **Added: the dev tools' "Clean drops" button.** The Tools tab's new button destroys every player's dropped item
  lying on this place's ground. Which is which is the player item retention's marks (ItemRetention): a player's
  drop - by any player, its mark riding its data from game to game - is what goes; what the place was made with, or
  a creature left, is unmarked and stays. The press works from either side: the place's owner's destroys its own and
  its diff takes the followers' copies with it, a follower's is told to the owner as a pickup, and the owner's world
  loses them the same (LootSync). Items in the air in a throw are left to land. Nothing sent between games changed.
- **Added: the dev tools' "Clear enemies" button.** The Tools tab's new button removes every enemy on this floor,
  in every game: sent to everyone, each game takes its own's out - the owner's roster then has none of them, and
  its diffs take the followers' bound copies with it; the followers' unbound ones (their own game's spawner's,
  hatched ones) go with the press. Players' stand-ins and summons are not the floor's foes and stay. One packet id
  is new (112); an older build drops it with a log line and nothing else changes.
- **Added: the host's "POI update time" rule ("[S] POI update time", in days, on the settings page under
  "NPC simulation").** How long places take to respawn, as one word for the session: -1 (the default) leaves
  the game's own tables - a settlement 3 hours, a random encounter or the wild 7 to 14 days, a point of
  interest 4 to 28 by how wild it stands, growth 10 to 20 days, a settlement's container crimes 240 hours;
  N makes every place the game respawns take N days to come back - settlements among them - and 0 respawns
  it the moment it's entered again; a place the game never respawns (a cave, a dungeon) never does at any
  N. The game's three time scripts (scr_locationGetTimeRespawnBase/Grow/ContainersCrime) are hooked where
  the game gives a time at all, its own tables running wherever the rule leaves them (PoiUpdateTime), and
  what a respawn leaves of a place goes to the others as it always has (WorldSync.Respawned, below). The
  rule rides the host's rules packet (HostSettingsPacket), as the others do. Protocol 5015, so every player
  needs this version.
- **Fixed: a place respawned while its respawner stood in it stayed un-respawned to the others till a
  re-join.** A place entered once the timestamps it was left with ran out respawns where it stands
  (scr_locationTriggerEnter, through scr_locationTriggerRespawnBase/Grow/Containers): the reset goes to this
  game's own saved state of the place - its presets' flags in locationsRoomsDataMap, the ones that decide
  what spawns afresh on a visit - and location state only goes out as a place is left (Locations.OnSaved),
  so to the others the place stayed as it was before the respawn: their spawners still marked spent, and a
  visit there finding it as it was, not as it respawned - its folk, loot and growth stale - while its
  respawner stood in it, till a re-join's full copy (ClientTick) set it right. Now the respawn itself sends
  what this game has of the place then - every room and preset, the flags just reset and the entities as
  they were when it was last left, the host's copy's own word (CopyList), only at the respawn's own moment
  (WorldSync.Respawned) - a follower's respawn going out too, the reset flags the world's news whoever's
  hand ran them. Nothing sent between games changed.
- **Fixed: the Brynn officials' workshop fees could leave a quest book stuck at the paid step for good.** "A 'Fee'
  for the Official" (and its ruby and wine siblings) takes the fee with `scr_quest_next_target` - a step's *advance*,
  which only lands where the quest stands where the payer's did. A payment whose shared call never landed (a sleep, a
  join, a dropped packet) left that game a step behind: the official's re-speak completes the quest from each game's
  own word of it, so the behind one waited for ever, its fee paid nowhere. Now who's past each fee and who's done
  with each quest is told like the quest triggers' item checks (QuestItemsPacket), and a game whose book is behind
  takes the absolute state - the quest started if its start never reached it either, then `scr_quest_set_progress`
  and `scr_quest_set_complete`, which skip a set to the value the quest already has, so the calls can go to everyone
  and only the behind book moves (QuestSync). A save already stuck at the paid step repairs itself once both are in
  the world (the paid word taken in, the fee's step set, then the official's re-speak completing it) - and the dev
  tools' **Repair fees** button mends one by hand: every fee quest the book has started but not complete set paid and
  complete, told to every game in the world (one press, in any one game - a payment that left no trace in any book,
  as one made in another player's dialogue window does, mended all the same). Nothing sent between games changed
  beyond the new check keys.
- **Fixed: a client could freeze, unable to act, when a room change came while one of its cutscenes was running.**
  The boar hunt's, most visibly: the ghoul's door let it out with its intro running (the cutscene controller's,
  scr_cutscene_start), and a room change came under it - and the cutscene's own stopper is the ghoul's animation
  end (o_ghoul_large_quest's user event, the only scr_cutscene_stop in that flow), which the room's end took the
  ghoul out before it could fire (the quiet removal at a floor's end, or the room's own going). The cutscene
  controller is persistent - the game's own sleep cutscene is left standing over a room change that way, flagged
  for its recovery (checkTimeskipCutsceneFinish, and the controller's step stops it once the change is done, its
  delayed script run with it) - so cutscene_on rode into the next room with nothing left to stop it:
  scr_is_cutscene's first clause blocked every input for good, the floor targets couldn't move and the turn never
  came - the client sat unable to act while the host waited on its turn. So a room's end now stops a cutscene
  that's on (the game's own scr_cutscene_stop, the camera back on the player as the ghoul's animation end puts
  it), the sleep's own left to the game's recovery; and a room change asked for while one is on is said in the
  log, with the room it asked for, so what asks for one under a cutscene can be seen next time (CutsceneGuard).
  Nothing sent between games changed.
- **Changed: "Player item retention" now re-applies to things already on the ground when it's changed.** Until
  now the length was stamped on a thing only as it fell, so shortening the rule left what's lying there to the
  old, longer turn (and lengthening it, or turning clearing back on, never reached it at all - turning it off
  in play left the old turn clearing all the same). Each marked thing now also carries the turn it fell (or
  last came back to the ground), and a change of the rule re-stamps the ones lying where the change is made
  from that turn - the new length over the same drop, so a thing already older than the new length goes at
  the next turn, and one the longer length saves goes at its drop plus the new length; -1 takes every timer
  off, in the watch here as in the saved state. A place entered after the change takes the new length at its
  load the same way, off the drop turn in its saved state, so where a thing lies doesn't matter: the rule as
  it stands is the one it goes by (ItemRetention). No protocol change: the drop turn rides the item's own
  data, which the loot sync already carries, and every game re-stamps by the host's rule where it runs the
  place.
- **Fixed: leaving a Blood Hex dungeon kept the curse on.** A dungeon modification's curse (the catacombs' Blood
  Hex - o_db_fever - the crypt's miasma, maddening whispers and blasphemous ritual with it) is turn-less: the game
  makes it as a floor is made while the boss lives and takes it off itself as the dungeon is left - its room-end
  event destroys it when the floor counter stands at 0, the surface. In a shared world the counter can stand at
  -1 by then (a refused exit spends the stairs' decrement all the same - the case TransitGuard guards - and the
  next click spends another; a load hands -1 on), and the game's `== 0` misses: the curse rode out of the dungeon
  with us for good, its bleeding chance and penalties with it, boss or no boss. On the surface - no dungeon
  controller standing, no floor counted - what of the four is still on our character now comes off with its own
  Destroy at every room entered, and a negative counter is corrected to 0 (WorldSync, on Rooms.OnEntered):
  the boss room's exit, and a curse a save kept from before it. And a cleared dungeon stays cleared: the boss's
  word (boss_alive) was dropped when it arrived while we were inside - a live floor's dungeon is left alone -
  and never said again, so leaving and coming back read the old one and set the curse anew; it is now taken even
  inside (only ever to false - a boss can't come back while its floor is live; SharedWorld.TileApply). And a boss
  killed before this version knew it: on the boss's own floor (the deepest), a curse on us with no boss anywhere
  in the room for five checks in a row corrects the flag and takes the curse off (WorldSync.CurseTick) - the
  flag could stand true in a game that never took the boss's last word (or that a stale word of another game put
  it back on), and entering again set the curse anew with no boss left to lift it. A broken floor counter reads
  as the first floor there (the game's own scr_dungeonGetCurrentFloorNumber), and one line says what the check
  saw at each floor entered. Nothing sent between games changed.
- **Fixed: rejoining a world with a quest item carried could crash the game.** The contract counter
   (scr_contract_target_number_change) reads further than the contract it is handed: for an item's create or delete
   news it reads the contract's dungeon tile's contract map by the contract's own Dungeon_Coordinate
   (scr_contract_get_dungeon_info -> scr_contract_get_map), and reads that map's values off the number that comes
   back. Either read can come back no map's number - a dungeon tile's contract_map index can outlive the contract
   it names (turned in, failed, expired, or one world's contract never sent to this one), or a joining client's
   tile map stands empty while the host's copy of the world is on the way (every contract's dungeon read coming
   back -4) - and a read through one is an access violation (the game reads ds ids off the number as it is): the
   crash at a rejoin with a relic box on the character. The counter is now guarded: a contract handed to it that
   isn't there, and a contract whose dungeon read comes back no map's number, count as no match, as a contract
   that simply isn't - the slot's news goes on to the contracts there are, and the one that isn't counts nothing
   until the world's word arrives (ContractSync). Nothing sent between games changed.
- **Fixed: a ghost cell in the pockets could stand till the next putting-right, and a thing made but never told to
  draw could hold its cells for good.** The hand's moves and swaps leave the cells a thing stood in reading as
  occupied - empty on screen, nothing put in, moved or taken from them - which the pockets' periodic putting-right
  (RepairPockets) clears within a tenth of a second and the game's own untelling gives up the same breath
  (CellsUntold). Now the grid is also said over the moment it's opened (the pockets' open routine, its user event
  1 - the toggle, a container's window and the ground's click all ride it): whatever the last sweep left reading
  as a gone thing goes at once, forced past the throttle, so the bag reads clean the breath it's opened. And a
  thing standing in the grid that can't be seen - made and never told to draw, its empty still true or its drawing
  never set (the game's Draw shows a thing only while !empty && is_drawning; every making and placing tells a thing
  as it goes, so an untold thing in the grid is no item of it) - is given up with its cells and logged by name
  (ItemDestroy), where before its cells read as occupied by a thing the eye couldn't find and nothing put right
  them. Nothing sent between games changed.
- **Fixed: three more havens for ghost cells - windows, empty windows, and a move cut short.** The pockets' ghost
  cells are now cleared the breath the bag is opened and swept at put-right, and an unseen thing given up with
  its cells - but three more places they could linger are sealed: (1) a window's putting-right (RepairCells) now
  leaves an unseen thing - made and never told to draw - out of what stands there, its cells freed: in a window
  it's left out, not given up, for a window's things are shared with the others' words and a thing destroyed
  there can be made again by the host's word against it. (2) An empty window's cells are now said over too:
  nothing stands in it, so every mark in it says a gone thing and is given up - a window with no standing thing
  (an emptied shared window) was before left wholly alone, and any mark left there stood ghosted for good. (3) A
  thing made way for another's word has its old cell and the coming one dressed as taken (itemID -1) for the
  breath of the move and lifted after - now lifted whatever comes of the move (try/finally): a move that threw
  left a cell dressed as taken, neither empty nor held, taking a put and giving none away. These three were
  likeliest to show when a client lagged and the host's words came in bursts - a burst made a window's changes
  in one breath (more things made, more makings-aside), and a lagged frame stretched the breath a ghost cell
  stood between put-rights. Nothing sent between games changed.
- **Fixed: moving a thing within a client's inventory could leave the cells it had stood in reading as occupied -
  empty on screen, nothing put in, moved or taken from them.** Wherever the game moves a thing by its own hand (the
  pickup, a quick-shift, the sort), it works the measure its sprite stands at out again first and gives the cells up
  second - so a thing whose measure had changed since it was laid there (a sync-made thing's look settling after it
  was put in, a stack re-sprited since) untold only its smaller rectangle, and the rest of where it had stood kept
  reading as it. The pockets' and windows' periodic putting-right caught that within a tenth of a second
  (RepairPockets), but in the breath before it the cells blocked: nothing could be laid in them, and a thing
  dropped over them was refused. The game's own untelling (scr_item_cells_update) now gives up every cell of the
  thing's container still reading as it, whatever measure it was told at - as the mod's own moves already gave them
  up (ClearItemCells) - so the cells read empty the same breath the thing leaves them, wherever it was moving.
- **Fixed: an enemy appearing could leave a ghost cell - blocked, shot-stopping, with nobody on it - and enemies
  could stand on a client's cell.** A unit the mod makes or binds where it already stands was in the room's grids
  at most in one of them: `scr_enemy_create` writes the position grid only, a stand-in's making neither, and
  `Units.Move` writes both only for a unit moving - so a fresh copy's cell read free to pathing here (walked onto,
  drawn through) and a client's stand-in's cell read free on the owner's screen (its units walked onto it, and
  the roster then had the enemy on the client's cell, held off it on the client's screen: out of step either
  way). A copy bound for a cell our player stands on was made on that very cell, overwriting the player in the
  position grid. Units made, bound, spawned and settled are now registered in both grids at the cell they stand
  on (UnitGrids: a follower's copies and the owner's spawn told of one, a player's stand-in and a summon's
  proxy), a copy for a taken cell is made on the nearest free cell round it until the cell is free, and
  GridRepair also puts the position grid right - a cell naming a unit that isn't there is cleared, and its
  held cells are now only the cells a unit stands on (its reserved cell, the one it physically walks on, a big
  one's footprint), not every cell beside a unit: a ghost one step behind a standing enemy was protected by
  those neighbours until the enemy walked onto it again or away. A player moved by another's spell now moves
  with `scr_change_coordinat` like the game's own swap (the `scr_invisible_teleport` it used touched neither
  grid, leaving the cell it left naming the player).
- **Fixed: a client could enter a different dungeon than the host through the same entrance.** A dungeon's floor seeds
  and levels live on its world-map tile, and the client took the host's copy of a tile only when it wasn't standing on
  it - or when it had no dungeon of its own there at all. Standing at the dungeon's door it already had its dungeon map
  (from the world copy), so the host's later words for that tile - the floor seeds its visits had written - were
  skipped, and the client's floors were built from its own seed instead: another dungeon under the same door. The
  standing tile's dungeon is now taken from the copy whenever no floor of it is live (on the surface, at its door);
  inside, a live floor's dungeon is still left alone, but the per-floor seeds we have none of are taken (SharedWorld).
- **Fixed: a tile word arriving between rooms was dropped for good, and the dungeon behind it was still another.**
  A tile applied only with a player standing in a room: the word sent as the first player generated a dungeon (its
  floor seeds, its saved graph) could arrive while the second player was between rooms - following them through the
  same door, in the fade - with no player to apply it into yet, and was gone. Their floor was then built from the
  derived seed alone, which is another seed than the accepted stored one whenever the first attempt was rejected and
  retried, and the two were in different dungeons under the same door: at the Bandit Fortress (31_24), the client in
  a generated dungeon of its own while the host was in theirs. Tile words that arrive between rooms are now held
  and applied next frame - and at the generation itself, before its seed is derived (WorldSync, SharedWorld).
  Diagnostics for the next report: a place is logged when it's entered even if the role doesn't change
  (AreaOwnership), a standing tile's dungeon taken or merged says its DungeonSeed word before and after
  (SharedWorld), and a floor's generation says its type, seed word and derived seed (WorldSync).
- **Fixed: a client carrying floor counter -1 entered the dungeon at floor 0 - a different place than the host's
  floor 1, in the same generated dungeon.** The logs of the report above settled it: both games generated floor 1
  at 31_24 from the same derived seed and the same stored word, but the host stood in
  `r_dungeon_generate#f1@31_24` and the client in `r_dungeon_generate@31_24` - the client's counter was 0 in the
  dungeon, the host's 1, so they were never in the same place. A load sets the counter from the save's
  groundLevel (scr_loadGame), which is -1 where a save has none - and a client that has carried -1 saves -1 back
  (scr_savegame writes the counter), so it handed -1 on forever: the entrance door's +1 from -1 is 0. No floor is
  negative: the counter is corrected at the landings after a load (JoinManager), at the entrance door before it
  counts up, and at a floor's generation (WorldSync) - ground level (0), or 1 in the generated dungeon being
  generated. Off by one at every floor below as well (the client's floor 2 read as the host's floor 1).
- **Fixed: turning a contract in at the host left its "go clear the dungeon" option standing at the giver for the
  client.** Handing in (scr_contract_delete) takes the contract off the giver NPC's contract list in the game that
  ran it, and the dialogue reads that list - but the contract copy that travelled (ContractData.Apply) only brought
  the contract map and the journal, so the client's giver kept the index: its next talk offered the turned-in
  contract again, terms and dungeon, as if never taken (the list is only rebuilt at the giver's next alarm, maybe
  after that talk). A contract that arrives here no longer active (turned in, failed, expired) is now taken off the
  giver's list here as the game takes it off there - every instance of the giver standing here, a follower's copy
  among them (ContractData).
- **Fixed: leaving a dungeon could leave its music playing under the area's.** A turn running during the exit's fade
  (a follower's round turn among them) spends the music controller's stop before the room changes, and its next alarm
  starts the dungeon's music again; the surface's own room-start update then finds music playing and starts none, so the
  dungeon's plays on beside a village's own. Once the room change is done, the music controller is asked again with the
  stop an area change asks for, and its pending area cues are dropped first (BattleMusic, on Rooms.OnEntered after a
  dungeon's room was left).

- **Fixed: a loot chest in the wilds opened onto a different roll in every game - host and client each saw their
  own loot, and both could be carried away.** A wilderness container's first roll reads the tile's containersSeed,
  which is not the same word in every game (a tile that respawned, or whose seed never travelled to the game
  standing on it), so the one-roll sync that dungeon chests got - first opener claims its roll from the host,
  rolls it in their own game, and the host takes the first roll said for it as the one roll, said to everyone -
  was never applied outside dungeons, and players who opened the same chest while the first opener was elsewhere
  (or after they had left) rolled beside it. Now the first opener's roll is the one loot everywhere: any first
  open claims it from the host (a host coming to the place, or first opening it with the roll already taken,
  makes the taken roll its container's, rather than rolling a second loot), an opener alone in the place but
  not in the session still says its roll to the host for whoever comes after, and a window opened in the same
  breath as the claim, still
  standing exactly as it rolled, takes the taken roll into it in place of its own. No wire change: the claim,
  grant, roll and taken-roll packets are the ones dungeon chests already used.
- **Fixed: the caravan's travel left the client behind, with nothing to show it was coming.** The move was taken only
  by players in the exact room the game keeps the caravan's tile under - a field's players stand in the field's own
  room, not that one, so at the camp they were passed over and stayed where they stood. Now whoever is riding along
  comes with the caravan whatever the camp's room reads, a room change of their own under way is waited out (the dark
  kept till it's done, then the move made), and only without a ride's word is the old camp checked - by the tile and
  the surface alone (the room no longer asked). And the travel is shown as it goes, as a coachman's paid ride is:
  while the host's confirm window for it stands, the reach square shows around the host (who'd ride along), everyone
  within it goes into the dark when the host rides ("<name> rides with the caravan..."), and the move brings them out
  at the new camp - the reach re-drawn as the travel goes on, and the dark let go if the ride's word stops coming (a
  crash, an ambush). CaravanRidePacket. Protocol 5014, so every player needs this version.
- **Fixed: Verren's cart left the client behind** - riding his free cart (scr_move_to_settlement) moved only the
  rider: the others in the place were told nothing they could take, and a ride begun while their own room change
  was under way was refused by it and dropped. The ride is a carriage ride now, as a coachman's is (CartRide): the
  rider tells the others it began with where they stand (CartTravelPacket grown by their cell), whoever is within
  the ride's reach (CartRide.Reach) of them in the same place goes into the dark ("<name> is taking Verren's
  cart..."), and when the ride is under way (CartTravelEndPacket) they make the same travel by the game's own fast
  travel - held in the dark till our own room change is free, instead of refused and left behind. The reach shows
  around whoever talks to the cart, as around the coachman. And the story's ride to Brynn - the world-map carriage
  (type 3) the brewery dialogue starts, which no word took at all - rides the same way (CartRide). Protocol 5013.
- **Fixed: enemies let out by a follower's own game stood there alone** - a deathstinger hive's hornets (its
  copy's defenders) showed on the client that let them out, and nowhere else: the owner's hive never had
  them, and no change ever took the client's away (only a full roster's tidy does). A unit our game lets out
  on a copy is now told to the place's owner, which makes it there as the game makes its own; its roster
  binds ours to it (AreaUnits). Protocol 5012, so every player needs this version.
- **Fixed: after loading a save, a client's area music could stay the dungeon's** - the music controller
  (re-made by the load, or carried over from the game before it) kept the last area's place type and its
  music still playing into the open (the same missed room-entry update as the light actualize on landing).
  On landing the controller is asked its room-start update again, with the stop an area change asks for, so
  the area put in is the one heard (JoinManager).
- **Fixed: moving a thing in a client's own windows (a backpack, a bag) could leave ghost cells where it had
  stood - occupied, nothing put in, moved or taken from them, and the sort would not clear them.** A thing
  picked up at a measure other than the one it was laid there at (its look settling after it was put in, as a
  sync-made thing's does) untells only its smaller rectangle, leaving the rest reading as a thing that's gone;
  the pockets' grid is put right as items stand in it (RepairPockets), but an opened bag's grid was no one's
  to put right - not shared, so no shared look ever read it, and the game's own sort untells only the
  rectangle each thing now measures. Every open window's cells are now read as the things standing in them,
  as the pockets' are (RepairPockets, RepairCells).
- **Fixed: ore veins were each game's own - a vein mined out in one game stood whole in the others, and what a
  miner who wasn't the place's owner dug out never reached them.** A vein is its spawner's roll in each game
  (whether one is made at a spawner at all, and which ore), and mining it ran in each game alone, so the same
  spawner held different veins in different games and two players could mine the same one out twice over; the
  ore and stone a follower's swing dropped were struck from their game as loot the owner didn't have (the
  host's included, where a client had got to the cave first and ran it). Now the place's owner sends its veins
  as they stand as players come together (and every so often after), matched by their spawner's place - each
  game's veins made to match, stage and mined-out included - and a swing's damage goes to the others, breaking
  the stage there as it did here (OreSync, LootSync). Veins are no longer read as opened containers
  (ChestSync). Protocol 5010, so every player needs this version.
- **Fixed: ore veins made to match the owner's could vanish from a place when its save was loaded.** A vein
  made from the owner's roster (OreSync) carried no room-entity stamp of a spawner's own, so the place's save
  never kept it - and on the next load the game's static check took away the spawner's rerolled vein at that
  place for a hash its save didn't have, leaving none standing (a follower that was last out handed its save
  over, so the vein went for everyone). A roster-made vein is now stamped as its spawner stamps its own -
  type, tag and preset, and the hash the game makes of its object and place - so the save keeps it as it
  keeps a spawner's, and a loaded save beside a spawner's rerolled vein leaves one. Protocol 5011, so every
  player needs this version.
- **Fixed: an ore vein could turn invisible where it stood - its tile occupied, nothing there.** Reading or
  touching a culled (off-screen) vein took it out of the culling controller's list, then put it down
  deactivated without putting it back: the controller only brings back what its list holds, so the vein was
  never on screen again though it was still there (OreSync). A vein put down is back in the list now.
- **Fixed: a client rejoining into a dungeon had no dark vision - nothing lit around them, only the dim explored
  tiles - until their first step.** The sight around a player new to a room is o_fogrender's flood fill, run by its
  user event 2 - and the game's room-entry way of running that is the making of the darkness effect
  (scr_unit_light_update: its making ends in the recompute). The darkness is the place's own, no unit's doing - but
  the stand-ins are o_enemy children, so the host's turn end made darkness on each of them, and the effect sync
  carried it onto the client's real character: already made there, their game's own light update skipped its making,
  and the recompute with it - a landed player stands waiting for their turn, no turn's break to recompute the sight
  either. The darkness is no longer sent (every game makes its own: CombatSync), and a client landing in the world
  sets the game's own deferred actualize (global.__light_actualize - o_controller's end step redoes the light grid,
  the attributes and the fog of sight) once, so the sight around where they landed is right whatever put an effect
  on them first (JoinManager).
- **Fixed: a client blocking an arrow or a sling stone spent none of their Block_Power.** A shot that reached a
  client's stand-in was resolved in the shooter's game (the owner's, for the place's own archers and slingers): the
  block there spent the stand-in's block recovery, and only the damage - nothing, when the block took it all - came
  back to the client's real character, whose Block_Power (and the recovery behind it) was never touched, so a client
  could block shot after shot at full power. How much recovery the block spent in that game goes to their player now
  (PlayerBlockPacket, an amount spent rather than the stand-in's new value - the stand-in's recovery is its own in
  that game, only its Block_Power is synced from their profile), and their character spends the same there. The block
  hook read the attacker as the target, so even a player's own shot at a stand-in spent none of theirs. Protocol 5009,
  so every player needs this version.
- **Fixed: a client's campfire showed no pot till the host opened it.** A fire's pot is the pot item in its
  `loot_list`, and the cooking menu reads it as it opens: it loads the pot's items and sets `have_pot` from
  which of the fire's looks it has. But the fire's own alarm that sets that look runs at its creation, and a
  room coming back can load the saved pot into it after - the pot in the list, the fire drawn without it, and
  nothing cooked with it. On the host the fire is the one that saved it, so it had it right; a client's fire is
  the host's by word alone. The look now follows the pot before the menu reads it, and a fire's word taken into
  a client's window shows the pot it brought and sets `have_pot` with it (ChestSync). As players come together,
  the host also says every fire of the place whole, so a client's fires stand as the host's from the start, not
  only after the host happens to open one. And the items a fire's word makes are marked as the pot's own, as the
  game's own save marks them - a room change then keeps them as the items they are, not numbers of nothing.
- **Fixed: what was left in a wild campfire's pot was gone after leaving the place and coming back.** A place's
  saved state keeps its containers' items - a campfire's pot (its loot_list) among them - and in a shared world the
  mod keeps that state as the JSON text the game decodes when the room loads. Stored states were written with this
  game's own list numbers for their items (ItemLists.Local): the game's decoder makes an item array a list of its
  own, marked, but a bare number stays a number - and another game's numbers, or our own gone with the room that
  held them, mean nothing there. The campfire's pot is checked as it loads (its alarm 3, and a container's window),
  and the dead numbers are taken out of it - the pot left empty. A state is now kept in its portable form, items as
  items (ItemLists.Portable), so the game makes them its own lists as it reads them, in any game and after a
  restart; an older state still held by numbers is taken in as well - what's alive here made an item, what's dead
  left out.
- **Fixed: a crash picking up an item whose data had no look in it** ("Data structure with index does not exist", in
  `scr_inv_atr`). The pickup copies the ground item's data map into the inventory's item, and that item's alarm reads
  its look (`i_index`) out of the copy: with none it takes the item apart and makes it again, and the pickup goes on
  reading the dead item's data. Ground loot with no look in its data is given the one it lies there with before the
  pickup reaches it (LootSync).
- **Fixed: swapping places with another player crashed the game.** The swap moved us onto their cell, then
  ran the world turn it costs as no instance at all (`Game.CallScript("scr_allturn", default)`). A turn
  begins by asking whether a cutscene is on (`scr_is_cutscene`), and that reads the running instance's
  `object_index` - with none, the game stops (an access violation, on a dungeon floor where turns are
  counted). It now runs as our player, as the game's own swap runs it from its menu button, and as
  StoneForge's own turn passing does (SwapSync).
- **Fixed: moving an item out of a client's pockets could leave a ghost cell where it had stood.** The
  pockets' grid was the one set of cells nobody put right: a thing picked up out of the pockets at a
  measure other than the one it was laid there at - its cells untold at the smaller measure, as a sync-made
  thing's are when its look settles after it was put in - left its covered cells reading as a thing that's
  gone: empty on screen, occupied underneath, nothing put in, moved or taken from them, however often
  asked. The grid is said again from the items standing in it now (RepairPockets, as RepairCells does a
  container window): a cell no standing thing covers reads empty, and a cell a standing thing covers
  reads as that thing. The equipment slots beside the grid are not its cells and are left alone.
- **Fixed: opening a dungeon chest a client already had open duplicated its equipment in the host's window.**
  A piece of equipment loaded from the chest's loot list takes the look the list saved it with - and the
  game's own Step re-derives that look from its duration tier every frame, against the look shift the
  loader never restores, so a few frames after the window opened the host's copy no longer read as the word
  the cell opened with. When the client's window state then came, that copy was taken for a put of the
  host's own: it made way to another cell of the window, and the client's copy was made in its cell beside
  it - the same equipment, custom data and all, twice in the one window, at every such opening. The cell's
  own word is recognized now across the two tellings of an item - the same item, the same data, the look
  in its data aside - so the host's copy is lost and theirs stands, one copy, as a window state's is
  settled elsewhere (ChestSync).
- **New setting: "Turn timeout" (30 s by default; -1 never skips).** How long a player in a shared round may
  go without acting before the round's owner skips them, so nobody holds a round up for good - the 30 s that
  was always built in, now the host's to set (ServerSettings, on the MP tab's Server section) and carried in
  the host's rules packet like the other rules. At -1 nobody is ever skipped: the round waits however long
  the player takes. Protocol 5008, so every player needs this version.
- **Fixed: the status effects the place's own units left on a stand-in never reached its player.** A unit's
  blow that's an attack replays whole on the player's game, and what it puts on lands there itself - but a
  blow that's a projectile, a spell or a throw only sends the damage its game worked out, and the effect it
  put on the stand-in stayed behind: a spitter's web (Web Spit's 纏網) left the stand-in standing caught in a
  game its player wasn't in, while their own character walked free. The effect goes to the player now, as the
  damage does, and their real character takes it - taken whatever the teamkill setting is, being the place's
  doing, as the stand-in's hits are - and the web the stand-in wears drops no net of its own at its end (a
  web's end drops one, and the real one drops in the player's game). Protocol 5008, so every player needs
  this version.
- **Fixed: the runes casters put under players' feet were neither visible nor harmful in a follower's
  game.** Draining Sigil's (吸血魔印) three runes and Sign of Darkness's (渎圣魔印) rune are the game's tile
  marks like a fire or an acid pool, but the ground effects sync didn't know them: an enemy caster's skill
  made them only in the area owner's game, and a follower walked over the spot unseeing and unharmed. They're
  shared now, as the other marks are: the owner's list carries each rune's cell and its turns left, each
  follower makes its own copy, and standing on the copy there runs the game's own step event - Draining
  Sigil's deals its unholy damage, and the caster-side bits (the vampire healing off it, the energy the
  Sign's caster drains) stay where the caster's real. A copy's own turn is skipped on a follower: the rune's
  turn zeroes its duration when its caster is gone, and a caster's instance never crosses the wire, so
  without that a copy would end itself the first turn it stood. Its turns left and its ending come off the
  owner's list, as with the other marks. Every skill-made mark the game has was checked for this: Earthquake's
  and Coals and Embers' tiles (地震術's and 熾煤的 marks) and the Blood Archont's lake (血湖) are shared too -
  Earthquake's strike reads its caster's magic power, which a copy hasn't, so a copy strikes with the standing
  player's lent to it as the caster; the Sign of Darkness's and the coals' strikes only name the caster, so
  the copy itself stands in (the energy the Sign's caster drains would be nothing on a mark). The lake's
  strike names its caster by the game's own fixed id - it strikes where that caster lives (the prologue
  fight's own game) and shows without striking elsewhere. What was left
  out on purpose: the traps (their own sync), the Burning Offering pyre's fire (the pyre is shared world, it
  catches in every game), and the purely visual marks (the crater, the bats, the cracks, the spike thrown as
  a missile).
- **Fixed: what an unexpected disconnect left behind is swept up.** A player leaving removes their
  stand-in at once - its view, its sprites, and every copy of the unit out of the world's grids,
  turns and effects - but a removal that couldn't finish left it for good: the game busy with a room
  change, a game call that threw halfway, or a player already dropped from the session before the
  mod heard they'd left. Over a session of crashes and reconnects those piled up as stand-ins with
  no player behind them. Now, every couple of seconds, a stand-in whose slot has no player left (a
  duplicate stranded off screen, or one made without its slot set, included) is taken out as a
  leaving player's is, and a view of a player no longer in the session goes with it. A summon's
  stand-in is its own sync's, untouched.
- **New: the caravan's prayer altars are shared, and each player sees their own race's.** The camp's three shrines -
  the human's praying spot, the elf's meditation spot, the dwarf's offering spot - are built by the caravan's
  upgrades, and the camp drew only the first one open, human before dwarf before elf: an elf at a camp with a human
  shrine had no elf's altar to pray at. The host now keeps which of the three are built as three bits, sends them as
  they change, and answers a client that asks for them; each game builds the camp with its own race's altar when that
  one is built, and with the game's own choice otherwise (ShrineSync). Protocol 5007, so every player needs this
  version.

- **Fixed: a world map player marker's nameplate could read "undefined".** A mark is drawn before any name is put
  on it (our own player mark, before we've a map cell to say) - and an undefined name read as text is the word
  "undefined". The plate now draws only a real name, and stays hidden till the mark has one.
- **New setting: "Show player skill cooldowns" (on by default).** Under a party frame's status effects, a row
  now shows that player's skills still on cooldown, only cooling ones: the skill frame, the skill's sprite
  greyed and the turns left over it, at the status effects' half size and in their very columns (the same
  drawing math, a row on). Hovering one shows the game's own skill hover (o_hoverSkill, made from the icon as
  on the card - title, type, cooldown, attributes and the coloured description all the game's), anchored at
  the icon by the live offset between the game's GUI places and the mod's. The icons carry no overlay, and
  their turns-left number draws at 0.7 of the status icons' text. The icon instances themselves stay
  invisible off-screen. The status effect icons get the same native hover (the game's o_hoverBuff, as a
  c_abstract_states makes on hover): its owner a plain c_abstract_states instance of ours. The effect's
  description travels resolved - the sending game parses it over the real effect's data map, so its numbers and
  the turns left are the player's own - with its type and colour and that data map itself (what the effect does,
  its attribute modifiers like XP gain +5% listed as the hover's attributes), in the party packet's last field
  (JSON, its "|" escaped); without any word of it, the raw text from the game's own map, placeholders taken out.
- **New setting: "Show player status effects" (on by default).** The party frames' status effect icons can now be
  turned off (the MP settings tab's Party section). Their effects are still sent and received - and still say
  who's out cold - only your frames stop drawing the icons.
- **New setting: "Show player skills" (none / active skills / all skills).** What the inspection card shows of
  another player is now a local choice (the MP settings tab's Player section, default all): nothing - not even
  the stand-in record's own skills; only their active skills with cooldowns; or actives and passives together.
  The skills everyone has (Craft, campfire, butchering, trap search, torch strike, cauterize wounds, and the
  Sudden Attacks and Halt passives) are left out either way.
- **Inspecting another player (right-click → Explore, or Shift-click) now shows their skills.** The card read the
  stand-in's own Alda-record skills (Taking Aim, Headshot, Power Kick, Will to Survive) and nothing of the player's.
  A player's actives on their fast panel now travel with the turns left on each one's cooldown, and their open
  passives by object name; the stand-in carries them as an enemy carries theirs - the actives in its
  `skill_active_set`/`map_skills` (made with the game's own `scr_create_skill_map`, the cooldown in the same entry
  the card's icons read, so a count still goes down under an open card), the passives made with
  `scr_create_skill_passive` in its `pass_skill` list, open. Nothing is taken off a unit whose card is open (its
  icons hold the maps and the passive instances), and a stand-in taken out now shuts its card first, as a removed
  enemy copy does. Panel skills with no icon object (Set Campfire, the butchering Flaying) are left out - the card
  makes each active's icon by name and stops on a missing one ("object <undefined> isn't interactive").
  Protocol 5006, so every player needs this version.
- **Fixed: a story battle's cutscene trigger force-moved every player who walked into it, in turn.** The trigger
  (o_cutscene_start_trigger - the manticore's cave, the troll's tower, the corrupted church) stands in every
  game, and each game's fired on its own player: stopped, walked to the cutscene's place and teleported there,
  the intro replaying for each. Only the first player in is moved now - their game's event runs as the game
  lets it - and every later one's is skipped, the trigger spent as the game's own firing leaves it: they walk
  in under their own power while the battle the first one started is already under way (CutsceneTriggerSync,
  the place owner's ledger of firings told to everyone there, and told again when somebody arrives there).
  Protocol 5005, so every player needs this version.
- **Fixed: an arrow or sling stone that hit a unit almost never left its ammo behind - the hit's drop vanished on a
  follower's screen.** The game spares a shot's ammo by a roll (50, less on a crit): a sling stone that makes it drops
  where it struck, an arrow a shield knocked down drops there too, and an arrow that makes it lodges in the struck unit
  to drop with its corpse. The lodgement was already relayed to the unit's owner (StuckArrows), but the drop on the
  ground was made only in the shooter's game, and the loot sync knew a shot's drop only by where an arrow *landed*
  (its user event 1, a miss): a shot that *hit* ends at its user event 0, which was never marked - so on a follower the
  hit's drop turned up next to the struck unit, far from any spot the sync believed ours, and was removed as loot the
  owner doesn't have. Only a drop that chanced to fall within reach of the shooter (or of a miss just before) survived,
  which is why hits hardly ever left anything. A hit marks its spot now, as a landing does (LootSync, and ItemRetention's
  retention mark with it), so what the hit drops goes to the owner and lies there for everyone.
- **Fixed: a client re-entering a dungeon that had been cleared - and since reset and remade - found the old floor
  still in its map: ghost tiles where the old rooms' saved things stood, and the fog of war lit in patches where
  nobody had looked.** A dungeon's reset (its timer run out, a contract done: scr_dungeon_reset_preprocess ->
  scr_globaltile_reset) deletes, for each floor, its saved room and its fog in the game that resets it, and remakes
  the floor's graphs and seed. The tile sync carried the new keys but not those deletions, so a client that wasn't
  the resetting game kept its copies: its next visit loaded the old room's saved entities (its chests, corpses, loot
  and breakables, at the old floor's cells) onto the remade floor, and read the old fog string - one digit a cell of
  the old floor's size - into the new floor's grid, laying its explored tiles wherever they landed. The reset is a
  shared call now, like the other tile resets, so every game deletes its floors' saved rooms and fog as the
  resetting game's did (a game inside that dungeon keeps its live floor - its leaving save is the current one there,
  and the host's saved room replaces it when it comes). And a fog left in the map at another size than the room being
  entered - a character's fog merged back at a join, or re-saved when leaving a floor a reset had remade elsewhere -
  is cleared as its fogrender is made, so a fog is never read into a room it wasn't saved from.
- **Fixed: a typed number (or text) on the MP settings page never landed - "Player item retention" (and Port)
  always showed as it was (-1, the default) on reopening the page.** The page's number and text boxes applied
  only on Enter (Submitted), and the game menu can take that Enter press before the page's frame sees it, so the
  value was never put in the setting at all: leaving and reopening the page rebuilt the box from the untouched
  value. They apply as they're typed now, as the sliders, toggles and choices already did - a number applies
  whenever the text reads as one (the setting clamps it to its range), and Enter just leaves the clamped value
  in the box.
- **Fixed: a multi-cell item quick-shifted (Shift-click) by a client left ghost cells behind it - its covered
  cells showing empty, yet nothing could be put in, moved or taken from them.** A shared window is said cell by
  cell by each item's anchor alone, so a bigger item's covered cells were no one's to give up: the copy another
  game destroyed for a taking (or a host word) gave up only the rectangle its sprite measured at that breath,
  a put laid over a taking in the same breath was made first and the taking then cleared the new thing's
  shared cells from under it, and a word for a covered cell found nothing standing there because the thing
  over it was anchored elsewhere. A thing taken away or moved now gives up every cell of its container still
  reading as it; takings in a batch are settled before puts, as the storage's merge already settled them; what
  stands in a cell is found by the cells a thing covers, not its anchor alone; and every look at a shared
  window (and every applying of another game's word to one) re-reads its cells as the items standing in them,
  so a covered cell left saying a gone thing, or nothing under a standing one, is put right instead of
  standing as a ghost.
- **Fixed: worn armour (or other equippable gear) dragged to the ground vanished instead of dropping.** Equipping
  can leave a dead nested entry in an item's data (a map or list marked in it but destroyed), and everything that
  clones or JSON-walks that data dies at it: the game's own drop clone came back undefined and the drop aborted
  (the item gone from the equipment panel, nowhere on the ground), ground loot with one was never synced (the
  owner's passes waited forever for data that reads whole; a follower's drop never sent), and at the next pickup
  attempt it was taken away as broken - so a worn piece dropped where players were together disappeared on every
  screen. Dead entries are taken out of the data now (the entry's already lost in the game either way) before a
  drop clones it, before ground loot goes out, and before a broken pickup is given up on - what still won't read
  whole is logged once instead of waiting silently. The drop window also opens on the drop event itself (user
  event 15 on inventory items - Other_25; ItemRetention's watch on it was hung on Other_15, user event 5,
  equipping), so forced drops that never reach the "dropped" log line count as the player's own too.
- **Fixed: the ancient troll's 3x1 body was only its middle cell to the game on a follower, so its side cells found
  nothing when clicked, and its shockwave was drawn a cell short on each side.** A big unit is written into every cell
  of its body in the position grid by the game's own movement code, but only as it moves: a copy bound where it
  already stood never moved, and the room's troll stands where it spawned until it walks. The cells are filled for
  it as it's made and bound now (only the cells its own poly fill marked, and none another unit stands on), and its
  body - whether it's big, and its cells - rides the roster as the owner has it.
- **Fixed: the ancient troll could trigger an attack of opportunity in a follower's replay.** Its
  `havePenaltyAttack` is false - the troll takes no attack of opportunity, and provokes none when it moves - but a
  copy's was its own to have, and the replay rolled the attack without asking. The flag rides the roster now, and
  is checked before the replay rolls one. It still landed on a client fighting the troll beside the host, so the
  troll's penalty attack is removed whole now: `scr_penalty_player_attack` refuses it however it is called (the
  troll's own step on the owner, or a follower's replay of it), the replay never rolls one for it, and its flag is
  forced false as it is made and on every copy - a client alone with the troll was never hit by it, and beside the
  host now isn't either.
- **Fixed: a client's melee strike couldn't interrupt the ancient troll's regeneration.** The strike lands on the
  follower's copy of the troll: the copy's regeneration ends (the +200% Damage Taken it leaves is forwarded to the
  owner like any effect), but the owner's real one stayed - its locks held, its healing going - and the roster put
  the copy back. The end is sent to the owner now (`UnitEffectRemovedPacket`), where the real regeneration comes
  off with its own Destroy event. Protocol 5004, so every player needs this version.

- **Fixed: the ancient troll's fight was missing half its look on the other players' games - the cracked ground
  its shockwave leaves, the shadow under its thrown rock, where that rock will land, the shards of its landing,
  and its roar.** The effect stream knew the thrown rock only as a shell: its sprite went, but the shadow its own
  Draw lays under it first - the same sprite again, flattened and black - was a second draw a single streamed
  sprite can't show. The cracked tiles the shockwave leaves (`o_shockwave_tile`), the rock's landing marker
  (`o_troll_rock_aoe_inducator`), the landing shards (`o_boulder_toss_part`) and the roar (`o_deafening_roar`)
  stood under no streamed family at all. An object's extra draws now stream as echoes of their own - a part
  number keeps each one's id apart from the sprite's, so each ends with it - and those objects join the streamed
  ones.

- **Fixed: town folk on another floor of a building were never simulated below 1.0, so they could neither come in
  nor go out.** Out of sight, scr_invis_enable_npc flattens a folk at x 10000 - the farthest from every player
  there is - so the "NPC simulation" level stood it down first and kept it there: AI off and out of the turns, the
  very turns that count its transfer delay down and bring it back through a door (scr_invis_disable_npc). A folk
  out of sight keeps its turns at every level now, on top of the share the level allows - its turn there does no
  work routine, only the coming and going.
- **A party frame clears its player on a right-click.** Right-clicking a frame opens a menu with Delete (a click off
  it or Escape shuts it): a player with no word from them - no state at all, or none for as long as their frame greys
  out "no word" - is cleared from the game, a kick for everyone when we're the host and a forgetting here on a
  client's screen when not (their stand-in and what's kept of theirs goes, as when they leave; the host's game still
  has them, and rejoining brings them back). The host's own frame is never cleared that way on a client - every packet
  in the game comes from them. A player who is in the world gets only their instance here taken out, made again from
  their next state.
- **Changed: a dungeon chest's first roll is made by the player who opens it, and taken by the host as the one
  roll.** The place's owner made the roll until now, in a window of its own - with everything opening a window
  here does to its game (its inventory, its walk, its camera) however far away the chest, and an ask that went
  unanswered wherever the chest was culled there. Now whoever first opens a chest nobody has opened claims its
  roll from the host and, granted, rolls it in their own game as the game opens it, saying what the window
  opened with back to the host; the host takes the first roll said for it as the chest's one roll and says it to
  everyone, so players opening it in the same breath never roll two loots or look in on different ones - the
  other's first open waits shut for the taken roll, and a roll said after (or by a hand without the claim)
  stands answered with it. A claim never answered still opens here after a moment, its roll said to the host as
  any first open's is.
- **Fixed: a chest opened by one player kept its lid shut on the others' screens.** A chest's kind holds its
  sprite at its open frame while a window of its stands in that game, and runs it back to shut once the window
  is gone - reading only its own game's windows, so a chest opened by another player (the host's by a client,
  a client's by the host) read shut here however long they looked in it. Their opening now runs here as the
  game starts it, the chest is kept at its open frame while they have it open, and let go as they shut it, its
  own closing frames running it back to shut as theirs shut.
- **Fixed: a client's first open of a dungeon chest opened the host's backpack and swung the host's camera back
  to the host.** The place's owner rolls the chest in a window of its own made for the moment, and making a
  container window opens the inventory beside it, stops the owner's walk, and resets the camera's drag as any
  real opening does - the moment's window gone again the same breath, what it opened stood and the camera back
  on following the host, who may have been watching from the asker's chest itself. The inventory the roll
  opened is shut again now, by its own closing event, the owner's walk and turn put back as they were, and the
  camera's drag put back as it was (by the game's own drag setting, its offsets with it), once the roll is
  saved: ours was only the roll. A roll asked while the caravan's storage stands open here is not made here at
  all (the window would shut it), and the asker opens here after its moment as before.
- **Fixed: a cook that remade what the pot held (a grilling, a salting) left the raw thing behind on the other
  player's game - the cooked one appeared beside it, and both could be carried away.** A cook's word for the cell
  says what it held and what it holds now; the other game's copy of the raw thing was taken only where the two games'
  tellings of it read alike - and the same item told by the two forms reads otherwise (the look one telling keeps in
  its data where the other's save leaves it out), so the copy stood, and what the cook made of it moved in beside it,
  the raw one moved to the player's pockets. What stands in a cell reading as the cell's own word - the word it
  opened with, or one the other game's word made - is ours to lose now, as a window state's word already is: gone
  where the other's word for the cell says otherwise, not kept nor moved aside, so the cook's state arrives as one
  thing remade, not two things kept.
- **Changed: unit pushing only happens between players.** The place's owner no longer moves one of its units off a
  cell another player's stand-in is on (MakeWay): an NPC or an enemy stays where it stands, and the stand-in catches up
  once the cell is free. Players still step aside for each other - on arriving onto another player's cell, and for a
  newcomer whose stand-in was made on ours. The hold that kept a swapped unit in place for a moment after a follower's
  Planar Exchange goes with it.
- **Fixed: a knockback could hand a client a free attack of opportunity.** An enemy knocked back out of a client's
  melee range - by the host's hand, or another client's - read on the client as the enemy stepping away on its own,
  and the client's replayed penalty attack rolled for it. In the game a penalty attack is rolled from the unit's own
  step (scr_turn) alone, a knockback's displacement (scr_change_coordinat) taking none. The owner now carries a
  unit's own steps on its roster entry, and the client's replay rolls only for those: a knockback, pull or teleport
  away provokes none, a unit walking out of range still does.
- **Fixed: a waiting player couldn't cancel their walk during a round.** Right-clicking clears a queued path without
  spending a turn - but the click's handler asks is_allow_actions() first, and in a shared round that says busy the
  whole time it isn't your turn (TurnRounds): the path stayed, and the character walked on with it once the round
  moved. The right-click is let through the gate now - for the one event that cancels a walk and does nothing else,
  and only while there's a path to cancel. It takes no action, so nobody's turn is spent, and on your own turn
  nothing changes.
- **Fixed: a client couldn't open a dungeon chest nobody had opened - it asked the place's owner to roll it, and
  the chest stayed shut for good.** The owner never answered: the asker's chest is off screen in the owner's game
  (its instances culled), and the ask looked only among the ones on screen, so it found none there to roll. And
  the roll itself, where it ran, ran the loot script rootless - the game's loot adds its items to the window it
  runs in, so they went nowhere and the chest read empty besides (its seed's grid axes were swapped, too). The
  owner rolls the chest now as the game opens it - in a window of its own, found among the culled and saved into
  the chest as a closing window saves it, gone again the same breath - and answers stamped as any close. And a
  roll the owner never answers no longer asks again at every click: after a moment the chest opens here, rolled
  as the game does alone, until players come together anew and it's asked again.
- **Fixed: a viper trap sprang once for every player, and its viper was seen by one.** The wilds' snake traps
  (`o_snake_trap`, left by the generation) stand in every game - a place is built alike everywhere - but each game's
  sprang on its own player and let its own viper out: every player set the same trap off once, and the vipers were
  in the springing game alone (the area roster took them for units the owner didn't have). The trap is the place
  owner's now, as the road ambush is: a follower's spring asks the owner to let the viper out - the owner's unit,
  streamed back with the rest - and every game takes its copy of the trap out, the springing one's at once and the
  others' as the word reaches them; the owner's own spring lets its viper out as the game does, and one already
  sprung isn't let out twice. Protocol 5003: mixed versions refuse each other.
- **Changed: the caravan's own folk can be traded with at any time - their work hours no longer shut it.** Alda,
  Darrel, Leif and Verren (the game's `is_follower`) were refused with "isn't trading now" whenever the state the
  roster carried wasn't "work", though the camp is theirs at every hour and the game keeps the followers' trade open
  all day (their trade hours [1,1,1,1]). The state still shuts a town trader's trade; not the caravan's.

- **Fixed: a client crashed picking up an item whose data had a destroyed part** ("Data structure with index does not
  exist", in `scr_inv_atr`). The pickup copies the item's data map with `ds_map_clone` - a JSON encode and decode - which
  walks every map and list nested in it: one gone (a mark left over a destroyed structure) left the clone undefined, and
  the pickup read it unguarded. Ground loot is now checked all the way through before a pickup reaches it, and one with
  a missing part is removed and logged, as one with no data already was (#72).
- **Fixed: two players cooking at one campfire cooked the same ingredients twice - the pot paid two dishes for one.**
  A cook takes what the cooking window holds and makes the dish where it stands, and every window at the fire holds
  its own copy of what's in it - so two games cooking the same thing in the same moment both consumed it, and both
  dishes stood. A fire's pot is the host's one version now, as a tab of the caravan's storage is: a client says only
  what its window changed, cell by cell, to the host alone, the host merges that into its version (its own window
  while one is open there, else the fire's pot), answers the sender, and says the fire whole to everyone after every
  change - every window and every pot stands as the host has it the moment it changed, and no client's snapshot is
  ever a say over it. A cook whose ingredient another game's cook already took is refused whole - the dish it made is
  not put anywhere - and the host's word takes the second dish back, the raw thing re-made where it stood: one
  ingredient, one dish. A stack's second cook moves the host's stack by as much as it said, never agreed away. What
  the player had already moved off the window is left alone.
- **Fixed: entering a new area crashed the game on a torch-bearing dark one.** A room's end took the units we stream
  out quietly - but only the unit itself: `Units.Remove` runs the effects' Destroy events, after the passive skills
  are taken. The darkness a torch-bearer fights by (`o_db_dark`) puts its torch away as it goes, re-runs the mob's
  setup and changes its skill sets, `is_open` set across passive-skill instances the same removal had already taken
  ("Variable set failed is_open - read only variable?"). The room's end now takes its units out as a gone owner's
  unit is taken out (`RemoveUnit`): effects and passive skills destroyed without their Destroy events, first.
- **Fixed: a client's thrown net held nothing on the host, and vanished from the thrower's screen.** The net the
  game puts on a target belongs to the target, not the thrower, so a follower's copy looked like an effect of its
  own: the owner never got it, and the copy was quietly removed a moment later. A net thrown from the bag now
  reaches the owner (its landing, which runs in the thrower's game alone, counts as the thrower's action), and the
  net rides the area roster - kept, updated and taken off with the owner's - so the copy stays while the real one
  holds. A follower's copy no longer drops a second net item when it ends: the owner's drop comes as loot.

- **Fixed: a client crashed on killing a torch-bearing enemy, and again rejoining after.** Taking a unit out quietly
  ran its effects' Destroy events - the game's own death's bookkeeping. One of them, the darkness a torch-bearer
  fights by, puts the torch away as it goes: that re-runs the mob's setup and changes its skill sets, is_open set
  across the passive-skill instances the unit's skill_sets_map holds by id - ids dead once the unit's skills are
  taken in the same removal, and kept in the map till its CleanUp frees it. The game never sets that is_open on dead
  instances, because it never destroys a unit's effects after its skills; a quiet removal, ordering aside, could
  (Units.Remove walks the effects again inside; a destruction the frame had held over runs later still). A unit taken
  out quietly has its effects destroyed without their Destroy events now (RemoveUnit, and a leaving player's
  stand-in): the unit's own lists, where those events undo the effects' entries, go with the unit itself.
- **Fixed: a player crashed while inspecting an enemy copy they were killing.** Closing a removed copy's Explore
  window (the last fix of this kind) was not enough: the host was inspecting the very unit it was killing, and died
  in the draw of one of the window's skill icons - on a skill map the copy's destruction had taken by then, and the
  game tore the whole room down from inside that draw, dying with an access violation in a chest's CleanUp. The
  window's icons hold the copy's own skill data maps (a shared map, not a copy), and an icon of a destroyed copy was
  still about to draw - whether the game's close missed the window, or the icons drew out the very frame they were
  destroyed in. A removed unit's Explore window is now shut for good wherever the unit is taken out quietly
  (RemoveUnit, and a room's end): the window closed as the game's own enemy death does, its icons closed (is_open
  false - the game's own "not drawn" for an enemy skill) and destroyed, a window of the unit's the close missed
  destroyed outright, and the cursor's inspect target cleared if it was the unit.
- **Fixed: Alda spun in place instead of walking over to disarm a trap.** A conversation or trade holds its NPC
  at the cell it took them at - whatever walks it off mid-talk is undone, so a town NPC's work word doesn't drag
  it off while everyone's watching. But a cutscene running under the talk is the talk's own doing: the game
  walking its NPC on purpose (Alda to a trap her dialogue set her to disarm, Verren across Gwynel's house). The
  hold doesn't fight a cutscene's walks now, and is taken again wherever the cutscene leaves the NPC, so nothing
  snaps back when it's over.

- **Fixed: a dungeon chest's loot was rolled once per player - the final chest could pay out twice.** A dungeon
  chest's first-open roll reads the floor counter (scr_loot_from_tables takes its tier from it when the chest names
  none), and the floor counter is each game's own: two games' first rolls of one chest disagreed, and both opening
  it (the boss chest, that the whole party reaches together) left each player their own roll - the loser's copies
  moved to their pockets, so the chest's loot came out as two. A follower's first open of one nobody has opened is
  stopped now and asks the place's owner to roll it instead (the same roll the game makes - the seed of the
  container's place in the world, the loot script under it): the owner's word fills the chest and it opens in the
  asker's hands, and the owner's copy counts as opened from then on, so its word goes to everyone as any opened
  chest's. One the owner never answers (it left) opens here after a moment and rolls as the game does alone. In
  areas the roll comes from the tile's containersSeed - the same in every game - and opens as ever.
- **New host rule: "NPC simulation" (a 0.1-1.0 slider, 1.0 the default)** - how much of a settlement's folk is
  simulated at once. A town's folk live their whole lives whether anyone watches: every world turn walks each of
  them through its work, its schedule and its sleep, and a crowded village costs that on every player's move. At
  1.0 they all do, as the game always has. Lower, only that share acts together: the ones nearest a player kept at
  it first (a client's stand-in, though culled off our screen, counts where their game says they are), the rest
  stood down where they stand - their AI off and out of the turn list, as a follower's copies are - until they're
  near a player again or the level rises. Folk in a fight (hostile to the players, or on a
  raider) is never stood down, whatever the budget, and everyone we stood down stands back up before each save, so
  no save keeps a town asleep at its AI. Whoever runs a place runs it by the rule (the host's, ServerSettings -
  offline too), and a follower's copies are the roster's word already.

- **Fixed: a waiting player couldn't look an enemy over during a battle round** - Shift-hover showed no magnifier,
  Shift-click opened no card, and the right-click menu never came up, whatever the round's others were doing. The
  hold the inspection keeps on the round's gate only kept the mod's own busy word off; the game's own could still
  say busy under it - the place's owner carries the held units' turn (alarm 4) on its player the whole round, and
  a spell's animation or an overlay says busy on its own. In battle the game's cursor takes that word and skips
  enemies outright: no hover marks them (unit_inspect_id), so no card, and the menu's is_allow_actions refuses
  before it builds. While the hold is on and the gate is shut, the game's two questions now read free
  (scr_unitTurnGetTime 0, is_allow_actions true): the cursor sees the enemies and the card opens. The only code
  that ever runs under the hold is the cursor's and the menus', and none of it takes an action - walking, attacking
  and using still wait for the round, and on our own turn nothing changes.

- **Fixed: the food left in the caravan campfire was gone for good - after a save and a load, the pot stood empty.**
  The camp's cooking pot is kept in the caravan's state (its roomMap), and its items travel between games the way the
  game keeps them: each a list of its own, held in the pot's list by its number. A state taken in from another game
  made those item lists anew and put their numbers in their place - but held by their numbers alone, the game's save
  (json_encode, which writes what a list owns nested in it, and numbers as numbers) kept only the numbers, and loaded
  again they were nothing: the pot emptied of its food, and of the rot each item carries with it (its Fresh, and the
  Timestamp the hours gone are reckoned from). A pot's list taken in now owns its item lists, as the game's own
  scr_save_item marks them, so the save keeps the items whole - and with them the game's own rot, worked out by the
  hours since each was set down, whenever the pot is opened again.

- **Fixed: entering Mannshire could stop the game when the guard sergeant's animation ended.** A player who follows
  another player's area can have a copy of Mannshire's sergeant, made from the area owner's roster and wearing the
  animation the owner has. A copy has none of the room's creation setup, though: its work target is still the game's
  -4, meaning no instance. The sergeant's Animation End event reads that target's work sounds without checking that it
  is there (unlike the base town NPC event), so the synced animation ending tried to read instance -4 and stopped the
  game. The event is skipped when the sergeant has no target to read; a valid target still runs the game's event
  unchanged, and NPC schedules, sleeping and skill synchronization are untouched.
- **Fixed: a client rejoining (host reloaded a save, then the client joined) found the dungeon's fog of war back over
  every explored area.** The fog of a room lives in o_fogrender's grid until the room ends, when the game writes it
  into the save data's locationsFogDataMap (its fogSave) - but nothing ever calls that, so the map kept the fog as the
  room was entered. A client's fog travels with its character: what it sent back to the host was stale (or, for a
  character made in the host's world, empty), and joining replaced the world's fog with it - the whole floor fogged
  again. Every save now first writes the fog into the map, as a room's end would, and a joining character's fog is
  merged with the world's, not put over it: a tile explored in either stays explored.
- **Fixed: a client crashed while its status window showed an enemy the host had killed.** The Explore window's skill
  icons read the enemy's skill maps for their cooldowns. A follower's copy of an enemy is taken out without the enemy's
  Destroy event, so the window stayed open while the copy's maps went with it; the icons' next draw read a map that was
  gone ("Data structure with index does not exist", from o_skill_ico's Draw through scr_get_value_Dmap). The window is
  closed for a copy before it is taken out now, as the game's own enemy death does.
- **Fixed: the dungeon's summoning circle (the rune that calls golems) wasn't shown in a client's game, and only the
  host could put it out by stepping on it.** The circle is a ground mark the place runs (o_sign_of_darkness_summoning,
  a c_tile_mark child): its rune and its spawns are the area owner's, and only the owner's game had it - a follower saw
  the particles of its animation, which effects stream, but no rune, and a follower's character stepping on its cell
  had nothing there to react. It's shared as the other marks are now (GroundEffectSync): a follower shows a copy,
  which doesn't run the circle's own spawning, and a player stepping on the copy asks the owner to put its circle out
  - as stepping on the real one does there.
- **Fixed: wild animals wandered into the caravan camp, and the camp stood empty in a client's game.** The camp is
  built where the caravan is: the tile's own generation asks the caravan's place (scr_caravanPositionGetX/Y), leaves
  the wild animals out of the tile the caravan is on, and puts the camp there (o_caravanLoader). That place is the
  host's alone - only the host moves the caravan - but a client's word of it was taken as the host's: a client is told
  where the caravan is, and the caravan has moved since it was told, so its word is stale at best. Taken, the host's
  camp would be built where the caravan isn't - the wild animals with it, and the camp's people nowhere - and the word
  would go on to the others, the caravan losing its place for good. The host keeps its own place now, whatever a
  client's state says of it, and the place is never taken away by a state that hasn't it: a client that never learned
  it, or a state that lost it, left the camp built nowhere. A client is told where the caravan is, and the tile the
  caravan came to is built again there - the camp with it - as the host's own game does when the caravan moves
  (scr_caravanPositionSet): a client that had been there already had the tile as it was without the caravan.
- **Fixed: the camp could be built without its people.** The caravan keeps its followers in a list of its own, and the
  game's global points at it: the camp is built from that list, so a follower just recruited is there to talk to. A
  state taken in could make that list anew - where ours had none - and the game's global would keep pointing at the old
  one: the camp built from a list that isn't the caravan's, with no one in it. The globals that point into the
  caravan's state are pointed at the map's own again after a merge.
- **Fixed: a follower lost the camp's horses, its delivery man and its training dummies.** The camp isn't shared:
  every game makes the same camp from the caravan's state, which is shared, and runs its people itself. Only Verren,
  the quartermaster and the followers were counted as the camp's, though: the rest were units the place's owner didn't
  have, and a follower took them away as such - the camp stood half empty. The horses, the delivery man, the dummies
  and the coop's chickens are the camp's now.
- **Fixed: a client entering a dungeon crashed the game** ("Data structure with index does not exist", in
  ds_unique_object_get, from o_dungeon_controller's user event 15 - the floor's generation). What a dungeon is lives
  on its world-map tile - its type, its floors, its saved floor graphs - and a client coming into the host's world
  reads the tiles from a copy that goes out a few a frame. The tile the client stands on was never taken: the apply
  leaves the standing tile's dungeon keys alone ("it's built here already") - true of a game that generated its own
  world, not of one that just emptied its world's data to take the host's - and so a client standing at a dungeon's
  door had a dungeon with no word of what it was, that no later copy of the tile ever filled (each was skipped the
  same way while they stood there). The game reads its type as none (-4), builds no room pool for a type it doesn't
  know (scr_dungeonGetParameters matches no case), and the floor's generation dies on the empty pool. Two parts: the
  standing tile's dungeon is taken now when we have none of ours to keep (the word we came for), and a floor whose
  tile still says no type - the copy still in flight - builds as the game's plainest dungeon (a catacombs) instead of
  crashing; the copy's word fills in behind it, and the floors after it are built as the dungeon really is (a word in
  the log when it happens).
- **Fixed: a smoke bomb's cloud left the ground it stood on blind for good.** A cloud (c_skill_aura_smoke - smoke and
  poison smoke) blocks the sight of its tile by a bit in the room's wallgrid, and takes it off again when it ends (its
  user event 5: the bit goes, and the tile's mark with it). A follower's copy of a cloud doesn't count down on its own -
  the owner's list says when it ends - so a copy the owner's list had lost was destroyed as it stood, and a plain Destroy
  is a thing the game's tile marks take no notice of: their Destroy event calls their parent's on and nothing else. The
  bit stayed where it was, and the tile kept blocking the sight for good - the ground around a smoke bomb (or a poison
  smoke) went blind and stayed blind, the cloud long faded. A copy taken away is ended the game's own way now: its end
  runs first, and the bit goes with it.
- **Fixed: a waiting player could still open the inventory and use, equip or drop an item on someone else's turn.**
  The gate on the round's turns counts the player as busy by the game's own word (scr_unitTurnGetTime) - but the
  game's windows ask is_allow_actions(true) before a GUI action, and that returns true outright while no enemy is
  attacking (in_battle): in a round with nobody's units mid-attack (bleeding out, on fire, worn by a status effect;
  a client whose copies of the enemies aren't attacking) the inventory stayed live. An item could be picked up,
  Alt-clicked into use, and its right-click menu's "Use" / "Eat" chosen - and the use itself, once the menu was up,
  runs with no gate of its own (the item's use event ends in scr_allturn: a world turn taken on another player's
  turn). The gate is set on is_allow_actions too now: while it isn't our turn in a round, the inventory's clicks and
  menus are as out of reach as walking or attacking. Looking around keeps working - the hold the inspection keeps on
  the gate (InspectInRound) covers the menus the game builds for it.
- **Fixed: a road ambush at the caravan camp killed the camp's people for everyone.** The wilds' ambush ("Ambush!")
  is a trigger the room's generation leaves on a road (o_ambush_trigger, from a roll of the tile's AmbushChance),
  which lets a brigand group out around the player who walks onto it. The trigger stands in every game - a place is
  built alike everywhere - but each game's fires on its own player and lets its own group out: a follower's brigands
  were units the owner never had, fighting on their own till the roster took them away - and the caravan camp's
  people being each game's own (AreaUnits), those bandits beat a follower's own copies of Verren's people to death
  at the camp, whose dying the caravan's shared state carries to everyone (scr_caravanFollowerRemove on their
  Destroy) - the whole caravan's people gone for all, from a fight only one game saw. And with every game rolling
  its own ambush chance at every build of the room, the ambushes multiplied with the party. The ambush is the place
  owner's fight now, as every other: a follower's trigger cries the ambush and stops their player, and asks the
  owner to let the group out around their stand-in - the owner's units, streamed back to the follower with the rest;
  the owner's own trigger fires as the game lets it. Protocol 5001: mixed versions refuse each other.
- **Fixed: towns full of NPCs dragged every game's frame rate down while they were shared.** The place's owner
  rebuilt and sent its whole roster of units - every NPC, chicken and sheep, each with its cell, health, state,
  animation, effects and cooldowns - every six frames, whether anything had moved or not, and a follower applied
  the whole of it again, twelve units a frame, for ever catching up in a big room. What travels is only what
  changed now: the owner holds what it last sent for each unit and sends just the entries changed and the units
  gone, and a follower catching up asks for the whole roster once and takes the changes alone from then on. A
  sprite's animation frame is left out of what counts as changed - a working town's folk change it many times a
  second and it says nothing that lasts (the copies run their own animation; every real change brings the frame
  along) - so a town at ease sends almost nothing. (Games of different versions refuse each other: the protocol
  flow number was raised.)

- **Fixed: the coachman ride's reach showed around everyone but the one talking to the coachman.** The reach drew
  from the talk each other player was in, so the talker's own game - the one where the ride gets paid - never saw
  it. It draws around us too now, from our own conversation (a trade with him or a listener's window draws none:
  no ride being arranged by those).
- **Fixed: a trade window whose trader was gone stopped the game** ("Unable to find instance for object index
  123807", in scr_is_buying). The window's refresh takes its trader's buy rules with no instance_exists to ask
  first, and the roster's word, a death or the floor's end can take the trader while the window stands - the
  vanilla close never had a trader already gone to read. Such a window closes itself now (the game's own way,
  with a word in the log), and its close skips the two reads of a trader that isn't there - the buy rules and
  the stock save-back.
- **Fixed: Mannshire's smith stopped the game at his work** ("Unable to find instance for object index -4"). His
  work routine turns him to where his work stands without asking whether it's there, and an NPC without its
  room's setup - a copy made for another player's game, or one a room built anew left behind - has none: his work
  is the game's own -4 "none", and reading a place off that stopped the turn. The smith and his son now work
  where they stand: their work, their second spot and - when no door of theirs is here to be sent to - their
  turning target are themselves.

- **Teamkill and the players-in-the-way-of-shots rule are one setting in three levels.** "Allow teamkill" and
  "Player intercept projectiles" are one choice now ("Teamkill"): none - players can't be harmed and are
  transparent to shots not aimed at them; players block projectiles - still nobody's harmed by a swing, a spell
  or a throw, but a shot in flight may take a player on its line of fire as its target; enable teamkill - players
  are targets like any enemy, taking the projectiles of the level before with it. The host's-rules packet carries
  the level where the two booleans were (protocol 72: mismatched games refuse each other); the two booleans the
  game reads (PlayerManager, CombatSync, TargetingSync) are read off the choice as its levels.
- **Fixed: a ranged attack on a chosen player was swung onto the nearest enemy.** The ranged attack is a skill of its
  own in the game's eyes (o_skill_attack_mode_shot), and its pre-shot event runs the aim through the target validate -
  where TargetingSync's repair read the answer "one of ours" as the game's own pick and, the shot skill being a skill,
  took the nearest real enemy within range instead. The repair now tells a deliberate aim from a swung one: what was
  aimed at one of ours stands whatever the cast (a shot at a chosen teammate is friendly fire, CombatSync resolves it),
  and only an aim elsewhere the game swung onto one of ours is re-picked - which AutoTargetGuard's isMobAgred has
  emptied of stand-ins besides, leaving the re-pick a net under it.
- **Movement spells that trade places take PR #99's way.** A move another player's spell (Planar Exchange, a Wormhole's
  teleport) makes of their stand-in is caught at the game's own move (`scr_change_coordinat`) while the spell's alarms
  run, and sent as `PlayerMovedPacket` - just the cell - to that player; their game puts their real character there
  with the game's own teleport (`scr_invisible_teleport`): no place check, no standing-still check, no free-cell check
  - the spell itself yanks whom it moves. The stand-in's record is a human NPC's now ("Alda"): the spells' target
  checks refuse a training dummy ("不行"), a person trades. And with PR #97, a unit their swap just put somewhere is
  left on its cell for a moment: MakeWay doesn't push it aside till their fresh state has their stand-in there.
- **Friendly fire takes PR #99's way, whole.** A player's stand-in wears their real defensive stats (the profile
  between games now carries dodge, protection, block power and crit avoidance, and whether they can block, beside the
  resistances), so an attack on it resolved here rolls against the player as they are; the damage it did goes to their
  game as a hit from "-1" (a player, no roster id to name), and a blocked attack spends their Block_Power too
  (`PlayerBlockPacket`). Status effects a player's spell puts on a stand-in stay in the caster's game, as the PR has
  them. The attack-select-mode gate is gone: with the host's "Allow teamkill" on, a player is a target like any enemy
  - cursor and highlight in the attack-player colour while it's on; off, they hover in the hover-player colour and
  the cursor stays plain. Protocol 71: mixed versions refuse each other.
- **PR #99's way of keeping auto-targeting off teammates, beside TargetingSync.** Where TargetingSync mends the
  game's picks once made - and only when a real enemy stands within the skill's range; none, and a picked
  teammate stood - the game's own predicates are answered instead: a stand-in is never "aggroed"
  (scr_isMobAgred, so the target validate's nearest-enemy re-pick never sees one), an ally of the player
  (scr_unit_target_is_ally - an enemy's view of them untouched), and an NPC just around Distracting Shot's own
  nearest-enemy pick (o_distracting_shot_Alarm_0, marked and unmarked - a standing flag would have the damage
  scripts read NPC fields a stand-in doesn't have). An aim at a teammate skips the target validate, so the
  emptied re-pick can't answer -4 "no target" where TargetingSync's repair looks only at a stand-in result.
- **The coachman ride's range shows while someone is talking to the coachman.** A paid ride carries the players
  within its reach of the rider, and till the ride began nothing said where that reach stood. Now, while a
  player here talks with the coachman, the reach shows around them on the floating-name layer: a square of
  tiles as far as the ride takes riders from their cell (the game's tile distance counts a diagonal as one
  step, so a square, not a circle), for as long as the talk lasts. Whoever stands in it when the talk turns to
  a paid ride rides along; drawn from the talk itself (TalkSync's word, already on the wire) - no packet of
  its own.

- **A coachman's paid ride takes the players around its rider along.** Whoever takes one tells the others it began
  (`CartRidePacket`: from where they stand), and the players within eight tiles of them, in the same place, ride
  along in the dark - the screen taken by the sleep's black ("<name> is taking a carriage...", `cart.ride`) - till
  the ride arrives (`CartRideEndPacket`: the tile it made for, the hours its journey took) and they come out at the
  same settlement: the hours on their clock, the room changed, the rest of the journey taken - the game's own
  arrival, without a map or cutscene of their own, and the price stays the rider's (they never see the coachman's
  confirm). The rider gone with their ride under way (a crash, a kick, the session) takes the dark with it: the
  players left in it stay where they stand. (Verren's cart keeps its older word, `CartTravelPacket`; the caravan's
  comings and goings keep CaravanSync's.)
  A client's own world-map caravan button stays refused: the host moves the caravan.
- **The players are on the world map now.** Each other player has the game's own player marker at the world cell their
  state stream already reports, so no new position packet is needed: the markers pan and zoom with the map, and a player
  who leaves (or is no longer heard from) takes theirs off. Your own marker is the game's, kept where you stand, wearing
  the nameplate "You" - "You + 2" with two players beside you - and drawn in front of the task markers the game puts
  over the same cell. A cell several players share keeps the one marker - the
  nameplate counts them ("x3"; a lone other player keeps their name), and the map's own hover window lists the cell's
  players by name, one to a line, yours first. Names draw under the same nameplate settings the world's nameplates use
  (size, colour, opacity, offsets). The markers' colour is a setting of its own ("Player marker colour" - white by
  default, the game's own look). (A new game object is
  added at the game's next start, as with any new object the mod brings.)
- **Fixed: an item stood twice in a client's window of the caravan storage that never stood twice on the host.**
  What a client had last put in a cell of its window kept its place there for good - a say of its own the host
  had never heard of (its word of the tab is no say over a window of it the host stands at) - beside the host's
  word of that cell, and every word of the tab after it was taken over that cell rather than made straight. The
  host's word of a tab is now taken whole, whatever we last wrote of it: our writer's marks go with the taking,
  and the window stands as the word has it, cell for cell.
- **The client's snapshot of the caravan storage is made the host's at every saying of the host's word**: when
  the host opens the storage (every tab's word said anew, whatever changed lately), when it sorts a tab, when an
  op of anyone's is heard into its list, when its window shuts or a tab turns - and each little while besides,
  the host says every tab's word anew whether it changed or no, so a snapshot that missed a saying is made
  straight whatever became of it.
- **Fixed: the autosort button of the player's own inventory did nothing at all when pressed.** A before-handler's
  word of "go on" was said backwards - the mod's say on the button's press skipped the game's own sort wherever it
  didn't take the press for the storage's (the storage's own sort went on regardless, by a second say of the
  mod's, so only the pockets' sort stood still). The press is let through now wherever it isn't the storage's,
  and the storage's is held back from sorting the tab itself on a client: the host sorts it and its word is
  taken. Only the storage's own button (the game binds it to the stash window by its object) is the mod's to
  take; the pockets' sort is the player's own, nothing of anyone's shared.
- **Fixed: the container mutex lock kept everyone out of a container nobody had open.** Whoever held the caravan
  storage gave their holding up by a word of their own - said when their window shut, whatever became of the
  window itself (its closing code may be done with it before the mod is told: destroyed, its lists cleared) - and
  what a player who's gone held is dropped, not kept for good.
- **Fixed: an item in the caravan storage could stand twice on the host - a timber of five made six - when a
  client answered the host's asking for a tab's contents out of a snapshot the host's last sort had displaced.**
  The host asks those with a container open what's in theirs when it opens one - the caravan storage never: its
  word is the host's list, which heard what they did cell by cell as they said it, and to ask is to hear a
  window's stale word of the tab again. A client's word of a tab whole is no say over a window of it the host has
  open, and a client's taking of the host's word makes its own list of the tab the host's, now, not at its
  window's next save - its snapshot is never staler than the host's last word.
- **A client can set its snapshot of the caravan storage straight: SyncStash (a tab, or all four tabs) asks the
  host's word anew and takes it over, list and all - a dev tool's action too ("Sync stash", Ctrl+Shift+M).**
- **Fixed: an item moved in the caravan storage on one game could stand twice in it - where it was and where it
  was moved to - for whoever opened the storage next.** A client's word of a tab could make a second of what the
  host held: its word of a cell filled, heard with a window of the tab open here, was made as it said, whatever
  the window already held; heard against the host's list with no window open, a put joined whole however much of
  the thing the host already had, and a stack of theirs put onto one they mirrored stood beside it rather than
  grown. A client's word of a tab now joins only as far as the host lacks the thing - so much of a stack as the
  deficit - and a cell's word that says what a window of the tab open here holds is no say over it. The storage is
  a container now, as the rest are: one player at a time has it open (any of its tabs - the others are told so and
  it stays shut for them), its holding is given up plainly when its window shuts, and a tab switched to gives the
  tabs left behind up.
- **Fixed: the caravan storage's autosort left the others with a stale order of the tab, and a stale window could
  put items back the sorting had moved - two of a thing where one was.** A client's autosort asks the host to sort
  the tab and takes the host's word back (its own game never sorts a tab of the storage), and the host answers the
  same breath - sorting the tab on its own open window if it has one, else on one made for the moment and said back
  into the tab at once - so the sorted order goes to everyone at once, and whoever has the tab open stands as it
  says, cell for cell. A host's own autosort is said the same way, its sorted window saved back into the tab the
  moment the sorting runs.
- **Fixed: Melting Ray showed as a short stub on the caster's tile for every player but its caster.** The ray is drawn
  by its own object, one sprite every 26 px from its caster to its target, so the single sprite the effects stream
  carries could only ever be that stub. Its two ends and its three sprites go as a beam now (BeamPacket), and the
  receiving game lays them along the line at the game's own spacing and angle - the end sprite over the ray - from the
  spell's first frame to its burn. The charge a spell is held with (`o_startcast_loop`) and Melting Ray's cast and
  blast go out the moment they're made, not on the next tick. Protocol 68, so every player needs this version.
- **Fixed: effects made in the same frame could arrive as one.** The effects stream went over LiteNetLib's sequenced
  delivery, which drops a packet a newer one overtakes: nine blast sprites made together reached the other games as
  one. They go reliably now, as does the end-of-effect packet.
- **Fixed: every streamed effect shared one echo.** Instance identity was read from the game's `id` variable, which
  comes back 0 for every instance here, so effects made together overwrote each other's sprite, place and frame. Each
  one carries a number of the mod's own now, kept as long as it lives.
- **Fixed: what spells leave on the ground didn't show on the other games** - the burnt marks after a blast (a quarter
  of a 2x2 sprite each, the quarter it was made with) and the craters Melting Ray, Flame Wave and the like leave. They
  fade a step at a time with the world's turns, so their state goes out as it changes, and stays where it was left even
  off screen. The fire flask's marks stay out of it: BombSync remakes those whole in the games it lands in, and
  streaming them would double them there.
- **A whitelist of conversations every player can have on their own** ("Npc->what for", in
  `Features/Talk/PerPlayerDialogue.cs`), starting with the Osbrook sergeant's starting gear. Everywhere else one
  player talks to an NPC at a time and the others listen in; on the whitelist each player gets the conversation
  themselves, even while another's is going (the NPC's own turn is still skipped, and it stays put, while anyone is
  in there). Its dialogue flags stay each player's own - not shared as the game marks them, and not copied from the
  host's save when a player joins - so everyone gets its first run: the sergeant hands each player their pick of a
  starting weapon instead of greeting them as an old friend.
- **Anyone can sleep, and everyone sleeps with it.** A client's bed only ever said no ("Only the host can sleep..."):
  now a client sleeps its own sleep, and every other player fades out with it ("<name> is sleeping..."), then wakes at
  the sleeper's clock - its hours are the world's, host or client (another sleeper's clock only ever moves the world
  forward). Waking, everyone rests as the sleeper did, wherever they are: the hours pass on them too (fatigue, health
  and energy restored, pain eased, hunger and thirst grown - the bed's own rates), and the vigor a good bed gives is
  everyone's, not only whoever stood beside it. A sleeper gone with its sleep under way (a crash, a kick) takes the
  dark with it instead of holding everyone in it. And a client's fast travel now moves the whole world's clock, as the
  host's does, instead of being taken back by the next tick. Protocol 67, so every player needs this version.
- **New host rule: "Only the host can sleep" (off by default)** - the older way back, at the host's word. When on, a
  bed only takes the host's sleep: a client's is refused with a word and a sound, the others sleep when the host does,
  and the sleep's vigor goes only to whoever stood beside the bed. When off, anyone may sleep, as the bullet above has
  it. The rule rides the host's rules packet (HostSettingsPacket) - one word for the whole game, shown on every
  player's settings page. Protocol 67, so every player needs this version.
- **With "Allow teamkill" off, a player's own blow at another player works nothing out now**: the game's damage
  calculation is refused on their stand-in - no number shows over it, and with nothing dealt, no health comes off
  it, no blood, no hit sound - and plain damage reaching it without a calculation (a bleed or poison still ticking
  from before, say) is skipped whole. One of the place's units' doing (PvE) still lands as ever, and movement
  spells still take a player along whatever the setting is.
- **Fixed: a rescued hostage followed one player's screen only** (whoever said "follow me" in their game); the
  others' hostage stood. An NPC's word of the world data - the hostage's following among it - goes to every game
  now as a dialogue says it, and each tells its NPC at once. (Games of different protocols refuse each other.)
- **Fixed: a trader off duty still traded on another player's screen** (the trade opened onto no stock at all). A
  copy stands where the roster put it for ever and its time of day never moves, so the trade was theirs to open at
  any hour. A trade now asks the trader's state first - the owner's word of it, come with the roster - and an
  off-duty trader isn't trading now.
- **Fixed: an NPC walked off its cell mid-conversation when other players moved.** The others' turns are skipped
  for an NPC in talk, but a town NPC's own kind adds its word after the family's, and whatever that walked it off
  with stood. Its cell is held now: whatever moves it during a talk is undone, and it goes where its word takes it
  when the window closes.
- **Fixed: a town NPC whose doors weren't loaded kept walking into a building over and over.** The game's word for
  an NPC whose doors aren't in the loaded rooms is back where it started - and its work then walked it to the door
  again the moment it was back, for ever. It stays where it stands now, until a door of its is here to take it.
  What a floor's end takes out and what an NPC's work re-targets are logged, so a town's people tell why they move.
- **Fixed: a room booked on one player's screen stayed shut to the others' beds.** The tile data's read of what
  a key holds took a bare number for a structure's id and left it home - and a room's rent is a small number, so
  it never reached the tile the others stand on, and their beds read the rent as run out. The game's own marks
  are the only word now: what it writes plainly is a value and goes as it is. A room's booking, its arrival, and
  what a bed here says of it are logged, so a shut bed tells why.
- **Fixed: everything in the caravan's storage doubled while a player had it open.** The game saves an open
  storage window back into its list every turn, and that word was taken into the very window it came from -
  where it read otherwise than the window's own (the game's save keeps an item's look out of its data, ours
  carries it), so every item was made a second of itself, and the doubling went out with the next close. The
  window's own word is never taken into it now, a word of ours nobody wrote loses to theirs as one copy however
  often it comes, and a tab taken from another game is remembered as it reads back here, not as it was sent -
  the same news doesn't travel for ever between the two.
- **Fixed: the host crashed when a client joined** ("Data structure with index does not exist", in the game's
  cursor draw). The world copy's read of a tile's data took a bare number for a structure's id and destroyed
  whatever lived at that number in the host's own game - the game's own cursor collision list among them - and
  the next draw read the ruins. What a tile's key holds is the game's own typed word now: a marked list or map
  travels as its contents and is remade on the other side; a bare number is only ever a number.
- **The "Shared intel" rule's "Full" degree is gone** (the option and the fog-lifting behind it): the rule is
  none or partial now, the game's own "?" marking what only another player sees.
- **Fixed: a client crashed when the host woke from a sleep** (an access violation in the game's own per-minute
  time pass). The wake's clock reached the client as a jump of the sleep's hours, and the game was made to walk
  through it minute by minute, every per-minute trigger with it - over a faded screen and a world being caught up.
  A jump past an hour is set exactly now: the clock lands where the host's is, the upkeep ran on the host's game,
  and the state streams as it does.
- **Fixed: a client's attacks of opportunity never triggered** (an enemy stepping out of their melee range stood
  unanswered). The enemy's move reaches the client's game as a replay, and the replay only moved the piece - the
  game's own movement code, which rolls the chance and makes the attack, was the owner's game's to run, and its
  adjacency check is its own player's. The replay asks the game's own script now, before the move lands: the
  chance is rolled on the client's screen, the attack made with the client's real weapon.
- **Fixed: a client leaving a building's floors crashed their game** ("Variable set failed is_open - read only
  variable?", in the game's skill-set machinery). Leaving a room destroys everything in it, and the destruction's
  cascade ran an enemy's exit bookkeeping - a torch toggled off, its skill sets changed - over skill instances the
  same destruction had already taken. The units a place streams (the owner's, and a follower's copies) are removed
  quietly now, before the room's teardown: no Destroy cascade, the state the save keeps untouched.
- **Fixed: a client crossing a building's floors could be loaded into the wrong place** (one client's game read
  the tile under them as a location from *their own* single-player world, and put them in that place's room).
  Coming into the host's world copies what its save keeps - and the client's own world's data for every cell the
  host's save doesn't keep stayed with them: two worlds' data mixed on one map, and a crossing that read the
  tile's location loaded the visitor's world's answer. The visitor's own world data is emptied as they come in
  now, and the host's copy fills the map alone. (Their own save file keeps their world for their return.)
- **Fixed: a crash entering a location after another player had** ("Data structure with index does not exist", in
  the enter marker's step). The location's own data on the world map holds the enter markers' list - a data
  structure this game owns, its number meaningless elsewhere - and the tile's data sync sent that number across,
  pointing the arrival's tile at a structure that isn't there. Structure ids stay home now (each game's markers
  make their own list), and a tile the first build poisoned heals itself as a marker touches it.
- **Fixed: a client's long statuses doubled their remaining turns crossing a map** (a fresh vigor quietly twice
  what it was). Two hands in it: the status-length rule stretches what a status is extended by - and a decrement
  of what's left, or the modifier re-applied with the turns it already had, went through the same stretch - and
  the automatic turn multiplier was writing the party's size into the statuses' length too, so every join and
  leave re-stretched every status on every screen. The statuses' length is the host's own word now (the automatic
  multiplier writes the day's length alone); a decrement and a re-making with the turns already on stretch
  nothing; only a fresh extension does.
- **Fixed: an enemy attacking a client stood still on the host's screen.** An attack on a client isn't resolved on
  the host - the client's game replays it on their character - so the real enemy never took its swing: no turn to
  the target, no hit's deformation on it, an attack read as the enemy standing still. The skipped attack now shows
  its swing (the attacker turns, and the hit's deformation wobbles attacker and stand-in both).
- **Fixed: two players starting a conversation with the same NPC in the same breath crashed one of their games**
  ("Variable o_dialogue.topic not set before reading it", at the dialogue window's Destroy). The one who started
  second yields, and their window was taken down before its conversation had named its topic - the window's
  destroy reads that name first thing. A window of ours is retired with a topic said now (its own, else nothing -
  the destroy's only read of it is a debug line), the listener's window with it.
- **Fixed: a room the client rented at an inn left the host unable to sleep.** A room's rent is kept in the
  location's own data on the world map, written by the game that booked it - the client's - and that word never
  reached the host's map: their bed counted the rent as long expired and refused them, while the client was
  refused by the sleep's own rule - nobody slept, gold spent for nothing. A location's own data keys (its name,
  its fraction, a room's rent) travel with their tile now, whoever wrote them, the tile the party stands on
  included.
- **Fixed: gear in a container doubled when a second player opened it after the first.** Both games roll a
  each other at the handshake, so every player needs this version.
- **The dev tools (Ctrl+Shift+M) open for everyone now**, and their Tools tab gained a "Clear statuses" button:
  every status effect off every player, in every game of the session - the buffs destroyed the game's own way
  (their Destroy events, off the unit's list, its stat changes undone) and the game's states with them.
- **Fixed: gear in a container doubled when a second player opened it after the first.** Both games roll a
  container's first opening from the same seed, but an equipment's rolled parts - a cloak's enchantment, a chain's
  make - come out of the two rolls reading differently, and the reconciliation took the differing words for two
  items: the second opener's copy moved aside, the first opener's made beside it, one piece of gear now in two.
  The second opener's roll is known for what it is now - the window's own opening word, nobody's put - and where
  the first opener's word names the cell otherwise, the roll's copy is gone and theirs stands: one of what rolled,
  the first opener's.
- **Fixed: auto-targeting skills (Distracting Shot and its kin) could still lock onto a player.** The game's own
  validation re-picks an enemy within the skill's range when the aim isn't one, but its pick counted only the
  enemies already in combat with the party and knew no other player's stand-in - which to the game is an enemy
  like any - so a stand-in in range stood as the target. The stand-in is set aside now: the nearest real enemy
  within the skill's range takes the cast, in combat with the party or not; only when no enemy at all is in range
  does what was aimed at stand.
- **Fixed: a client's long statuses doubled every time they went through a door or a map's edge.** The follower's
  copies take the owner's effects as they are - the status-length rule's word already in them - but the re-making
  of an effect went through the game's maker unguarded, and the rule stretched it again: once a map's enter, once
  its exit, a "fresh vigor" quietly becoming 4x, 8x what it was. The owner's durations are held from the rule now,
  and the game's own remake of what's on (its buff trigger re-making an effect with the turns it already has) is
  told from a fresh application, which alone the rule stretches.

- **A new "Shared intel" rule (the Player section, the host's) sets how much of what the party senses is shared,
  in three degrees.** None: everyone's eyes are their own - the game's own "?" (a noise, Pathfinder) alone.
  Partial: an enemy only another player sees or hears stands under the game's own "?" on your screen too (what the
  mod has done since it began sharing senses). Full: what another player sees shows plainly, their vision counted
  with yours - while their game reports the enemy among the ones it sees, yours draws it out of the fog, "?" gone.
  The host's rule: one for the whole game; Partial by default.

- **The MP settings page opens with a tip: middle-click any setting to reset it to default.** The tip sits at the
  top of the page in the game's language, and the page's sections can now be arranged freely - a header on its own,
  or a blank line between sections.
- **New "Status effects force turns" rule (the Turn order section, the host's; on by default).** A status effect that
  burns turns - a bleeding, a burning, a poisoning, acid - holds play in the turn phase while anyone here has one, as
  combat, bleeding out and burning always did: nobody's moves hurry the world through its turns while one of the
  party ticks, so a bleed ticked away whole turns while the party hurried somewhere can't bleed them out on the way.
  The turn order's banner says whose turns the effect is burning. Every game runs the host's value.

- **Fixed: one player taking a hit pulled the whole team's morale and sanity down with them.** The psyche counts the
  enemies around the player to decide which of its states gather - Panic, Anxiety, Heroism, Irrationality and the
  rest - and a teammate's stand-in is an enemy to the game (an o_enemy child showing the state they're in), so a fight
  one player was in wound everyone's triggers up together: the draining states fired off each other's fights, Panic's
  own per-enemy morale drain counted the team, and no calm state could gather while a teammate was in combat. The
  psyche counts only enemies actually after you now - the stand-ins are out of its counts - so each player's morale
  and sanity change on their own.
- **Fixed: clients got none of a sleep's morale or sanity back.** The host's sleep shared its hours with them, but
  only a client standing beside the host's bed got the rest's morale and sanity from it; one anywhere else got the
  plain rates with both at zero - and the host's bed is usually just that, the host's. Everyone sleeps the same hours,
  so every client rests as the sleep did now, its morale and sanity included; what stays the bed's own is the
  fresh-vigor buff, still only for one beside it.
- **A player's dropped things survive a place's loot respawn, and a "Player item retention" rule (the World section,
  the host's) can clear each one on its own clock.** The game wipes a place's dropped loot whenever the place
  respawns it - its respawn timers, a dungeon reset, the caravan moving on - so gear dropped where someone died
  could be gone when they walked back for it. Player drops (and the gear a death drops) are marked as theirs now
  and spared that wipe, wherever the place is. And the new rule - how many turns each stays on the ground, counted
  from its own drop, -1 (the default) never clearing - keeps the ground from filling up: the place's owner's game
  clears each marked item as its turns run out and tells the others, one past due when a place loads again is gone
  before it's seen, and nothing of it is looked at while it lies off screen.
- **Fixed: a unit its own passive keeps alive stayed at one health for good when a client's blow was the killing
  one** - the blood golem's case. Its Flesh Explosion passive catches the health inside the damage and clamps it
  back to one (its dying throw: two turns standing, then it blows up), so what reached the owner was a blow that
  had "left one health" - and the real golem's own passive, which only takes over below one, never did. It stood
  at one forever, while the client's copy blew itself up, the roster built it again whole, and hitting it did
  nothing at all: a blow that takes one health to one health sends no packet. A blow a unit's own keeper holds up
  at one is a killing blow now: it's dealt in full on the owner, below one health, and the real unit's own
  passive takes over there - the golem counts its two turns and explodes, as it does for the host's own blows.
  The same for every keeper of its unit (a doom thrall's inevitable doom, a chainbound's unbreakable armour, a
  KO'd NPC), for skills' and spells' blows as for attacks', and the copy's own dying throw is undone on us - the
  real one's game deals the blast and sends it as a hit on us, so nobody takes it twice.
- **Fixed: joining a place another player was already in could stop the game - usually Mannshire's, the one with
  the most to take over.** Two ways a removed or woken unit could be left reading as gone: a passive skill taken
  with its unit was only marked for the frame's end, and a tick of theirs still that frame - a hive's reading its
  health - found its owner gone ("REAL argument incorrect type undefined", the orchard's beehive); and a unit woken
  off screen (a broken placeable, a stand-in taken out) stayed in the culling controller's list as it was
  destroyed, whose walk reads each listed instance with no check - it read one that was gone. Skills die with their
  unit at once now, and waking anything takes it out of the culling list as it goes.
- **Fixed: a colour setting that had been at 0% brightness came back grey** - black keeps no hue or depth of its
  own (HSV loses both there), so the brightness slider, up from 0%, grew a grey where the colour was. The last
  colour that had colour in it is kept now, and the slider returns to it: red down to 0% and back is red again.
  A colourless one stays colourless, as it should.
- **The colour settings pick the saturation on a slider of its own now** - a row is three sliders (hue,
  saturation, brightness) and no numbers: the first moves the colour around the wheel, the second greys it or
  fills it, the third darkens or lights it. A grey dragged to full depth takes the hue the hue slider sits on.
- **The party frames sit where you put them** - two new settings (the Multiplayer section, "Party frame X offset"
  and "Y") move the frames, and their slide-away tab with them, from the screen's right edge by up to 200 pixels
  each way - out from under the game's own panels, or wherever they're wanted. And a "Party frame scale" (0.1-2.0)
  sizes them - frame, portraits, bars and text together.
- **The turn order sits, sizes and stacks as it's set** - a new "Turn order" section: X and Y offsets from the
  screen's centre, a scale (0.5-2.0) over the portraits and their text, and the layout - a row across the screen
  as it always was, or a column down it, whose-turn marker at the column's left edge and whose-turn and why text
  relaid out to the column's left.
- **Fixed: the scaled party frames stopped the whole mod UI drawing** - the drawing asked the game's runner for
  draw_set_transform, which this game has no such built-in of: the HUD pass threw, three times, and StoneForge
  paused it ("Reload it from the Mods window to retry"). The frames scale by hand now - offsets and sizes
  multiplied, and the text drawn by the game's own text call at the scale it takes in hand.
- **Fixed: a throw in the nameplates' or a stand-in's draw stopped the game** ("trying to draw non-existing
  sprite", as a client's first moments in the world did) - a draw that throws let the game's own Draw run in its
  place, and the nameplates' instance has no sprite to self-draw. A throwing draw is skipped now, its first
  failure logged; the next frame draws what it can.
- **Middle-click a settings row: that setting is as it shipped** - the one-setting, no-questions cousin of the
  game's Defaults button (which asks first and does them all). The control is rebuilt showing the value, the
  page staying where it was scrolled to.
- **The Settings menu holds the game's input while it's up** - the game's own no-click (o_gui_no_click, as its
  dialogue and overlays make) over the whole menu, all tabs: the mod's page isn't the game's own GUI, and the
  world behind read clicks and keys meanwhile - a slider drag swung the sword.
- **Added: a "Hover player colour" setting** - the outline and overlay a player under the cursor wears while the
  game is not in the attack-select mode, whoever they are and whatever "Allow teamkill" says, white by default and
  picked on the same three sliders as the attack colour is. The attack-select mode itself still wears the attack
  colour (and with teamkill off it wears nothing: no offer, no hint of one).
- **Changed: the multiplayer menus, dialogs and status messages follow the game's language** - the Multiplayer
  screens (Host Game, Join Game, Join a Friend and the rest), the join and Steam dialogs, the players' panel with
  its kick button, the session's statuses (hosting, connecting, version mismatch, who joined and left), the death
  screen's choices, the party frames and turn order, the sleep's black screen, and the Follow menu entries say
  their texts by the Localization folder now, in English and Chinese, as the settings page already did.
- **Fixed: a chest another player had unlocked and opened was still locked for you** - the fix 0.6.1 made was lost
  in the rework of container sharing, and a container another player opens or closes where you are, or that the
  place's owner sends as opened, has its lock (`is_lock`) cleared in your game again, as building entrances already
  were.
- **Fixed a player being attackable outside one's own turn with "Allow teamkill" on.** The hold that lets a waiting
  player inspect another (the game's Shift-click card) stood on the stand-in's click event itself, and teamkill on,
  that event carries the click-attack too: the round's gate was held open for the blow, so a left-click or the
  right-click menu's Attack landed mid-someone-else's-turn. The hold now covers only the inspect click - the game
  marks the card to open before it - and an attack click waits for the round like any action.
- **With "Allow teamkill" on, a player can now be attacked only in the game's attack-select mode, and draws the
  attack outline while it's held**, as any enemy does: until now their stand-in took a left-click (or the
  right-click menu's Attack) whenever the setting was on, and the game drew them no highlight - it takes their
  neutral stand-in for no target at all, and its own highlight has nothing to copy (a stand-in's look is drawn by
  the mod, not the game's compositor). Now the stand-in's click events run only while the mode is held - the
  ATTACK_MODE key (Ctrl by default) or the aggressive stance - the menu offers its Attack only then, and the game's
  attack highlight shows on the one under the cursor, as it does on any enemy; a menu's Attack left open from while
  the mode was held does nothing once it's let go. Off, or out of the mode, they read as teamkill-off stand-ins: no
  attacks, no outline - Shift-click inspect and KO inspect untouched.
- **The attack a player may take now wears the "Attack player colour"** - a new multiplayer setting (the Player
  section, each screen its own; hue and brightness sliders with the colour previewed in a small rectangle at the
  row's end, the game's attack red by default): the outline and its overlay on a player under the cursor in the mode take it, and
  so does the game's attack cursor over them - drawn solid in the colour on the game's own cursor sprite, and on
  the native cursor sprite where the video settings use one. And the cursor reads them as the game reads any unit
  now: the game's enemy cursor made a player under it the attack cursor whatever the mode (their stand-in carries
  the enemy's flag), so merely hovering a player looked like picking a fight - out of the mode, or teamkill off,
  the plain cursor stands, the attack cursor only where an attack may land. The inspect magnifier (Shift-hover, a
  KO) is untouched either way.
- **Fixed the colour settings showing every colour red and blue swapped.** The nameplate colour (and now the
  attack-player colour too) is a 0xRRGGBB value - but the game's drawing reads its colours the other way about,
  red in the low byte: the nameplate's default 0xFFFF00 came out cyan, not yellow. The values' meaning is
  unchanged; what the game does with them is now right (saved colours keep working, and now show as typed). The
  nameplate colour picks on the same sliders-and-preview row the attack-player colour does.
- **Fixed: the game's action log could error the moment a blow landed ("trying to index a variable which is not an
  array")** - the lines a replay of another game's hit or attack makes here are thrown away again, but each of them
  had also taken a slot in the log's animation queue (the "delay logs" setting, on by default): left counting lines
  that were gone, the queue ran past the list's start and the log's draw read past it. The queue is put back with
  the rest of what a replay borrowed.
- **Fixed: a tooltip in a language written without spaces (Chinese) drew as one long line, running off its
  frame, where English wrapped as it should** - the game's own text wrapping breaks a line on spaces only,
  and a sentence in Chinese is one unbroken word to it. The settings page wraps its tooltips itself now:
  between words where the writing has them, between characters where it doesn't.
- **Changed: the settings page marks a server setting's tooltip itself** - the "[Server Side]" (in English;
  the other languages have their own) before the port, the player limit and the session's rules is read from
  the Localization folder and put there by the page, which knows which settings are the server's to set,
  instead of being written into every tooltip's text - so a translation of the mark serves all of them, and
  the English one says "Server Side" as the others do.
- **Added: a container mutex lock, at the host's word** - the multiplayer settings' "Enable Container Mutex Lock"
  (the host's setting is the session's, as the other rules are): when it's on, only one player at a time has a
  container open - another player's opening of one that's someone's stops before it starts (the game's own opening
  skipped, and the game's log tells them who's looking in it); two opening the same one in one breath are settled
  as ever, the last to close it deciding what's in it. With the lock off (the default), containers, cooking fires
  and the caravan's storage are many-at-once as they are without it. Protocol 59, so every player needs this
  version.
- **Fixed: what one player put into a container or a cooking fire never reached the others while they watched -
  it took a closing of the window, and containers' contents could multiply on the ground** - most items (food,
  potions, arrows, maps: everything with a kind of its own) were told to the others under the name their data
  carries ("map_osbrook"), and that name is no object's: the game's loader took it for a weapon's key and made
  nothing of the telling, so every change of such an item was lost until a full telling of the window, and a
  container whose contents came as another game's telling came out short of them. Items are now named as the game's
  own save names one (the object's name; only the one bare o_inv_slot item - a weapon, whose kind the data carries -
  by the idName in it), and the loader makes what was told. Where a telling still can't be made, ours that made way
  for it goes back where it stood instead of being told of again in another cell and the cell said empty - which
  had the item in both games' hands, or in neither. A change to what a cell holds where the item stayed in its
  place - a like item put onto a stack, growing it - is now said as well, and a thing moved within the window says
  the cell it left: both were unsaid before, the stack doubled and the item in both hands once a full telling had
  both games remake it. A made item's data comes as it was sent and stays as it came (its uses left and its look put
  back on the item itself), and an item that didn't live through being made is left out rather than remembered, so
  the other game's copy is never taken for gone. Containers whose contents were saved under the old names heal the
  next time either player closes them.
- **Fixed: a container's contents could be undone by news of it that was older** - the place's owner's catch-up
  snapshot taken before your close of it reached it could put back what you'd taken out and take out what you'd put
  in, and two games closing the same chest at once could each be left with their own. Every piece of news of a
  container's contents now carries a stamp, and a game takes news only if it's newer than what it holds of that
  container: the last to close it decides, the same way in every game, and the owner's word stands only where nothing
  newer is held.
- **Fixed: two players moving things in one container at the same moment could duplicate them or lose them** - both
  games held their own copy of everything in it, and a change said against stale news simply overwrote what a newer
  change had already put there: two games putting into the same cell left only one of the two items, and two moving
  the same item to different cells could end with it in both their pockets. A change now says what the cell held as
  its sender believed it, so stale news is known stale: two words for one cell are settled the same way in every game
  - whoever's slot is the earlier keeps the cell, and what the later had there moves aside (another cell of the
  window, else the player's pockets, else the ground), never destroyed for losing its cell. Two games taking, or
  swapping, the same item in the same moment settle as they did: the later slot's copy is taken back.
- **Fixed: a chest closed just as the share between you flickered could lose its news for good** - the others' states
  a moment behind, a room changing, the connection blipping, and what you'd put in was nowhere but your own game. A
  close is now kept till it's gone: what's in it is read once its window is well shut, sent once the session carries
  it, and said again when players come together, for whoever missed it. News that can't be put in its container yet
  (off screen) is kept and tried until it goes in - of several, the newest kept - and only a container that will
  never take it is, said in the log. Chests, barrels, tombs and cooking fires.
- **Added: cooking fires and the caravan's storage are used together, not one player at a time** - another player
  cooking at a fire no longer shuts your cooking window: many may cook at one fire at once, the pot and what's around
  it going between the windows cell by cell (and settled the way containers' cells are, when two reach for the same
  spot), what each left saved in the fire as each window closes - the last to close it deciding, by stamp. The
  caravan's storage too: many may have it open at once (its four tabs shared like containers' cells, under keys of
  their own), and what changes a tab outside any window - fodder taken for the horses, gold counted out - goes to the
  others as it's noticed, instead of waiting for the one using it to come out. Protocol 58, so every player needs
  this version.
- **Added: the multiplayer settings have a tab of their own in the game's Settings menu** (Esc -> Settings), next to
  the game's own tabs, as UI+ adds its "UI+": your name and name tags, party frames, and the host's port and player
  limit. The tab places itself below whatever tabs are already in the column - the game's own and other mods' (MSL's,
  UI+'s) - rather than a fixed slot, and its texts follow the game's language (English and Chinese). They're
  still on the mod's page in the Mods window too, and both show the same settings.
- **Fixed: town NPCs no longer sat down at their chairs through the day or went to bed at night.** A townsperson
  mostly has no spot of its own to work at: what its room's setup gives it is a schedule - chairs to sit on morning
  to evening, a bed for the night - and it's the work routine the #86 fix skipped (`scr_npc_work`'s turn over the
  time of day) that sits it down and puts it to bed. An NPC keeps the routine now when it has a schedule but no
  spot: its work is noone, and nothing in the routine reads it. Only one with neither a spot nor a schedule - the
  copies we make of the other player's units - skips it and stands where it is, as in 0.7.0.
- **Fixed: a crash when two corpses of a kind lay on one spot** ("An item with the same key has already been added",
  in `CorpseSync.Apply`, as when a golem's death burst left two on the same tile). A corpse's key is its kind and
  tile, so two could share one: a follower now takes the snapshot's entries in order instead of filing them by key
  alone, and makes a corpse for every entry left over.
- **Fixed: the caravan camp's crash as it rose at its destination ("Data structure with index does not exist", in
  `scr_inv_container_add` - the coop's eggs among the reads).** The game keeps a camp's saved items by the numbers of
  their lists, and the numbers are shared between the camp's state (global.caravanRoomMap) and the containers built
  of it: a container's list is a clone of the state's, the same numbers (ds_list_clone keeps values, not marks). Our
  sync made those numbers' lists the state's own - nested, owned, so the save's json_encode writes the items whole
  (ItemLists.Take) - and the game saves the camp every time a room changes (`o_caravanSaver`): it clears the state's
  roomMap (ds_map_clear, destroying what its entries owned - the taken lists among them), and writes the camp afresh
  from the containers standing in it, whose clones now hold numbers of lists gone. The next camp built read those
  numbers as its containers rose (the coop's eggs: scr_container_add_new_item reads every item list's container, cell
  and stack), and the game crashed on a number of a list gone - on the host and the client alike. A window's opening
  was spared by GuardLoading's cleaning (#82); the loader's egg loop was not. Now nothing is destroyed while a number
  still points at it: what isn't one of this game's items is taken out of the state's lists as the camp is built from
  them, and of containers' as they're laid into them (the fire's items poured into the pot on arrival among the
  reads), and in the camp each container and the state are given item lists of their own - deep copies, the state's
  marked so the save keeps them whole - so however one is destroyed, a container with the camp it stood in, the state
  with the entry it was saved in, the other's stay good. Nothing sent between games changed.

## 0.7.0

- **Fixed: a crash when a second player entered Mannshire** ("Unable to find any instance for object index '-4'", in
  `o_village_standing`, #86). The smith works at a spot his room's setup gives him, and the copy of him in the second
  player's game had none. A town NPC with no spot to work at now stands where it is instead.

- **Fixed: Wormhole's runes and Seal of Insight's "Places of Power" tiles were neither visible nor usable to the other
  players** (#80). Both are the game's tile marks, which the ground-effects sync only knew the hazard kinds of (fire,
  acid, smoke, poison, blood, lava), so a follower never made them. They're now sent with the ground effects: a follower
  shows the rune and the tile, and standing on a Place of Power there takes its buff as it does in the caster's game
  (each game's marks are its own, so the buff goes to whoever's own player stands on it).

- **Fixed: Planar Exchange pushed the swapped enemy off the caster's old cell** (#87). A stale state of the caster - the
  cell they'd left, sent a moment before the swap - made their stand-in move back onto it, and, running the place, our
  game pushed the enemy aside to make way. A unit a follower just swapped now stays put for a moment, until their fresh
  state has their stand-in where the swap put it.

- **Fixed: Melting Ray showed as a short stub on the caster's tile for every player but the host** (#80). The ray is
  drawn by its own object, one sprite every 26 px from its caster to its target, so the single sprite the effects stream
  carries could only ever be that stub. Its two ends and its three sprites now go as a beam, and the receiving game lays
  them along the line at the game's own angle, from the spell's first frame to its burn. The charge it's held with, its
  release and the blast at the end of the line are streamed as they're made, as a client runs none of them.

- **Fixed: effects made in the same frame could arrive as one.** The effects stream went over LiteNetLib's sequenced
  delivery, which drops a packet a newer one overtakes: nine blast sprites made together reached the others as one.
  They go reliably now.

- **Fixed: every streamed effect shared one echo.** Instance identity was read from the game's `id` variable, which
  comes back 0 for every instance, so effects made together overwrote each other's sprite, place and frame. Each one now
  gets a number of the mod's own, kept as long as it lives.

- **Fixed: what spells leave on the ground didn't show on the other games** - the burnt marks after a blast (a quarter of
  a 2x2 sprite each, the quarter it was made with) and the craters Melting Ray, Flame Wave and the like leave. They fade
  a step at a time with the world's turns rather than by the frame, so their state goes out as it changes, and stays
  where it was left even off screen.

- **Players can fight each other: friendly fire and teammate targeting are back** (#79). A player's stand-in is now a
  target the game's click-to-attack picks up (its `is_player_enemy` is set), and what another player does to it - a
  weapon's swing, a shot and its area, a spell, a skill, a summon's hit, a throw - hurts that player. The stand-in carries
  the player's real defensive stats (their dodge, protection, block, crit avoidance, added to the profile sent between
  games), so an attack on it resolves in the attacker's game with the target's real armour, dodge and block counted; the
  damage it did - already after all of that - goes to the target's game (a new packet), which takes it off their real
  character. Left with none, the game's death runs for them as any death does. A movement spell that moves another player's
  stand-in (Planar Exchange, Wormhole) moves that player too.

- **Protocol 53**: new effect, beam, decal and friendly-fire messages, so every player needs this version.

- **Added: the multiplayer settings have a tab of their own in the game's Settings menu** (Esc -> Settings), next to
  the game's own tabs, as UI+ adds its "UI+": your name and name tags, party frames, and the host's port and player
  limit. The tab places itself below whatever tabs are already in the column - the game's own and other mods' (MSL's,
  UI+'s) - rather than a fixed slot, and its texts follow the game's language (English and Chinese). They're
  still on the mod's page in the Mods window too, and both show the same settings.

## 0.6.1

- **Fixed: places another player found stayed a "special location" on your map** (#62), with that as their name
  when you came near. Finding a place takes its rumour off the map, but only in the finder's game, and a tile with a
  rumour is always shown as the rumour. Rumours are now taken off, and put on, for everyone, and one left on a place
  already found is taken off when anyone comes onto it.

- **Less work every frame for each other player** (#38). Each other player's character re-did all of its setup every
  frame - taking itself out of the turn order (a walk through every unit there), its cell, its fixed values, its
  resistances, its light - a few milliseconds per player, all session. That's now done twice a second, and its cell
  only when it moves. Hosting with nobody else in, your own state isn't read every frame either. (The slowdown that
  built up the longer you played, in single player too, was in StoneForge: fixed in StoneForge 0.9.17.)

- **Fixed: the caravan's chickens, horses and dummies could vanish, and the coop stop laying** (#75). A player who
  had only followed the host into the camp sent the camp back as their game saved it - without the units the host's
  game runs - and the host took it. They now send the host's camp back instead.

- **Fixed: the game could crash entering the caravan camp, and a campfire's pot and its contents could vanish**
  ("Data structure with index does not exist", in `o_campfire01`, #82). The camp's containers were sent between games
  with the sender's own numbers for their items, which mean nothing in another game. They're now sent as the items
  themselves, and a campfire's items are checked before it looks at them.

- **Fixed: caravan updates failing at every unit in the camp** ("caravanDataMap.roomMap...callerId couldn't be taken",
  #73). Each unit's empty `callerId` couldn't be read from the update and is now left out. Protocol 48, so every
  player needs this version.

- **Fixed: a player listening in on someone else's conversation couldn't leave it** - neither Esc nor [Stop listening]
  closed the listener's window, only the talker ending their conversation did. Esc is now read by the mod itself (the
  game's own Esc on a dialogue goes through `scr_dialogue_advance`, which the listener's window doesn't take), and
  [Stop listening] is also found by its label. Starting and stopping listening is now logged ("Talk: ...").

- **Fixed: "Packet receive failed" (an SEHException in `MapFogSync.Chart`) for a client joining the host's world.**
  The host's paper map reached the client before the client's own paper map was made, and the game's
  `scr_globalmapPaperUpdateArray` threw. The tiles are now kept until the client's paper map exists
  (`scr_globalmapPaperExists`), then charted; a failure there is logged instead of dropping the packet.

- **Fixed: a chest another player had unlocked and opened was still locked for you**, and had to be picked again. A
  container another player opens or closes where you are, or that the place's owner sends as opened, now has its lock
  (`is_lock`) cleared in your game too, as building entrances already were.

- **Fixed: a contract another player turned in just vanished from your journal.** It's now listed as completed, as
  the game lists its own, with a line in the action log (`Contract completed (village): another player turned it in`).
- **Changed: everyone who had a contract gets its reward when one player turns it in** - the same gold as the one
  who turned it in, said in the action log. Not when catching up on joining.

## 0.6.0

- **Fixed: the game could still stop at a trader's stall** ("Variable Index [1] out of range [0]", in
  `c_TraidingSpot`, #69), when another player entered the village. 0.5.0's guard looked for the stall's trader by
  instance, but rooms name it by object, so it never found one and let the step go ahead. It now finds the trader the
  way the game does.
- **Fixed: most of a dead client's things were lost** (#74). Everything a player drops on death reached the area's
  owner at once, and all but 10 were turned away as "more than 10 a second", a limit against runaway loops. It's now
  300 a second, enough for a full inventory.
- **Fixed: a crash picking up an arrow** ("Data structure with index does not exist", in `scr_inv_atr`, #72). An item on
  the ground whose item data was gone is now removed when a pickup reaches it instead of stopping the game, and logged.
- **Fixed: turn-based rounds stopped while an animal was still fighting a client** (#70). A boar or bear going for a
  client counts as fighting that client's stand-in in the area owner's game, which the game only counts as combat near
  the owner's own character, so the rounds ended after the first turn. The owner now counts any unit going for a
  player's stand-in as that player being in combat.
- **Maps read by any player are shared** (#77, #62). Reading a map (or anything else that charts the world map: a quest
  showing a region, the land you walk) charts it on everyone's world map, and when someone joins, each player's
  charted map is put together, as explored land already was. Before, only the host's charting reached anyone, and only
  after loading again. Protocol 47, so every player needs this version.
- **Changed: one bad part of the caravan's data no longer stops the rest being taken** (#73). A client sometimes
  failed to take the host's caravan state ("Packet receive failed", an SEHException in `DsMap.AssignFrom`), which left
  its caravan behind the host's. It's now taken a part at a time: a part that fails is logged by name ("Caravan data:
  … couldn't be taken") and skipped, and everything else still arrives.
- **Fixed: contract offers went missing from village boards** (#76): two instead of three, and none after a night.
  Each game's day runs the offers down and gives some away at random, and a client's day did that its own way and sent
  the result to the host. Now only the host's day does: a client deletes no offers itself, and the host ignores a
  client's change to an offer nobody has taken.

## 0.5.2

- **Fixed: players couldn't join a long game's world** ("Packet too large", #68). A save over 1 MB once compressed
  couldn't be sent, and joining players were left waiting until they disconnected. Worlds up to 32 MB compressed can
  now be sent. Protocol 46, so every player needs this version.

## 0.5.1

- **Explored land on the world map is shared** (#46): a tile any player uncovers is uncovered on everyone's map, and
  when someone joins, what each player had explored before is put together. No extra discovery XP: that stays with
  whoever first visits a place.

- **Enemies turn on the player beside them** (#47): one fighting a player across the room, with another player right
  next to it, now goes for the one next to it, as it would after being hit by them. And a follower's hits count
  towards whom an enemy goes for, as the host's always have, so a player attacking from range draws enemies too.

- **Arrows and bolts stuck in an enemy drop when it dies, whoever's area it is** (#63): before, only the player who
  ran the area got theirs back.

- **Battle music plays while anyone there is fighting**, not only when an enemy is after you yourself - as the MSL
  version did.

- **Lutes are heard by everyone there** (#65): each note a player plays is played in the others' games from their
  character, with the floating music notes over them, and the music fades out while they play, back 10 seconds after
  their last note - as the MSL version did. A new message: protocol 45, so every player needs this version.

- **Fixed: a crash entering or leaving a town or an inn** ("array_set :: variable Index [1] out of range [0]", in
  `o_cameraController`, #56, #66, #67). Each time the player's sprite changed - every blink - the mod read the game's
  array of the player's sprites, and one of those reads failed inside the game; its camera crashed on its next array.
  The sprites' numbers are now kept and the array read again only when the game makes them anew (new gear), and the
  player's shadow offset, which never changes, isn't read at all.

## 0.5.0

- **Fixed: the game could still stop at a trader's stall in Osbrook** ("Variable Index [1] out of range [0]", in
  `c_TraidingSpot`, #55), for example leaving the elder's house. A town NPC whose doors were set aside for a moment
  could be left with none if that moment was cut short. Its doors are now always put back, and a stall whose trader
  has lost its doors for any reason skips a step instead of stopping the game.
- **Fixed: an enemy knocked back by the last player to act in a round could still hit from where it had been** (#60),
  even from two tiles away with a one-tile attack. A client told the round it had acted as its attack began, so the
  enemies could move before the knockback reached the place's owner. A client now says it has acted once its action has
  played out (at most 3 seconds later), after anything it moved.
- **Changed: players coming back to a world get their own character again** (#59). Characters were handed out in the
  order players joined, so with one player missing, the next took over their character. A player who has played in the
  host's world before now gets the character they last played, whatever order they join in. New players still get a
  free one in join order, and the host can still move anyone waiting on the main menu's player list.
- **Fixed: butchering gave a client nothing** (#58): no meat, no hides, and no mini-boss trophies from Jorgrim's Gore
  and Glory. What it dropped was taken for loot that wasn't the client's and removed. Butchering now counts as the
  client's own drop, so it lands for everyone, and the corpse is butchered for everyone too, so it can't be butchered
  again for a second lot.

## 0.4.12

- **Fixed: 0.4.11's blocked-tile repair threw an error every couple of seconds** (#37), "stoneshardmp threw in Tick"
  (an SEHException in GridRepair), and freed nothing. It called the game's script with the wrong arguments.

## 0.4.11

- **Fixed: tiles nobody could walk onto** (#37), for the player who'd entered first, until someone walked over them or
  the game was reloaded. Moves the game's own walking doesn't make - other players' stand-ins, knockbacks and swaps from
  another game, units copied and taken away - could leave a cell blocked for a unit that wasn't there. Every couple of
  seconds, while players are together, such cells near them are freed.
- **Fixed: a client's game stopped as the host left a tavern** ("I64 argument is unset", in `scr_pat_prototype`,
  #40). A town NPC coming back into view through a door that wasn't in the room was only caught when none of its doors
  were there. It's now caught whenever the door the game would pick isn't there.
- **Fixed: the game stopped as the host came into Osbrook** ("Variable Index [1] out of range [0]", in
  `c_TraidingSpot`, #49). A town NPC with no door in the room had its doors taken away for good to keep it from
  crashing, and a trader's stall reads them every step. The doors are now only set aside for that one call.
- **Fixed: the camp's training dummies chased and hit a player** (#43). Handing the area's units back to a player
  who'd been following switched every unit's AI on, the dummies' too. Units whose AI is off of their own stay off.
- **Fixed: an item a client dropped and picked straight back up could lie on the host's ground still** (#45), and come
  back to the client as a second one. Picked up before the host had sent it back, it was never reported taken.
- **Fixed: Wormhole's mark vanished a turn after a client cast it** (#48). The client took Wormhole's debuff off the
  host's unit as not its own (the game owns what a player's skills make by the player's object), and the mark went with
  it. Effects and noise made by a player's skills are now counted as theirs everywhere.
- **Fixed: Planar Exchange's swap often failed on the host** (#48): needs StoneForge with the `Units.At` fix. The host
  never found who was on the cell to trade with and refused the move.

## 0.4.10

- **Fixed: Determination never struck for a player following another** (#37). The game strikes a unit standing on one
  of the skill's marks during that unit's own turn, and where you follow another player the enemies are theirs, never
  taking a turn in your game. Now an enemy that comes into one of your marks is struck in your game, and the hit goes
  to the area's owner as your other attacks do.

- **Fixed: the game stopped at the mill** ("Variable o_npc_miller_dog.is_work not set before reading it", #41). A town
  NPC that had lost what its room sets up for it - here, the miller's dog in the host's game - crashed its work routine.
  Such an NPC gets the game's default instead.

- Preserve corpse butchering loot as flat object-name/count/chance pairs. Neither network conversion nor save
  cleanup treats these as inventory-item list IDs anymore (#37).

- **Fixed: a client's Planar Exchange and Wormhole did nothing in the host's game** (#29): the swap and the pull back
  stayed in the client's. The game gives what a player's skills cast the player's object as its owner rather than the
  player, and the client didn't count that as its own, so never sent it. A player's summons and bombs are checked the
  same way now, for every character.

## 0.4.9

- **Dying drops everything you carry**, bag and worn, where you fall, and you come back as your checkpoint with nothing
  on you - go back for it (with friends). Before, only what you'd picked up since the checkpoint dropped and the
  checkpoint's gear came back with you, so gear left in a chest before dying was had twice. For the host's respawn too.

- **Fixed: a client's clock fell behind the host's** (the host at dusk, the client at midday) - and the host's world
  turns stopped reaching it. The host numbers its world turns for the clients, and started the count over at each of
  its room changes; a client that hadn't changed rooms took every turn after as an old one and dropped it, until the
  count caught up. The count now runs for the whole connection.

- **Fixed: the caravan quest split the players up.**
  - **Verren's cart takes everyone there**: riding it from the brewery to Brynn moved only the player who took it.
    The players in the same place ride along now. (A coachman's paid ride is still your own.)
  - **The quests' marks on the world map are everyone's**: Verren's cart at the brewery and in Brynn, places cleared
    or opened, a place's description, the quests' own flags (and a quest's camp appearing on the map) were set in one
    player's game only - the carriage seen by one, Verren by the caravan seen by the other.
  - **Darrel is where Verren said, for everyone**: the tavern is picked at random and kept in the asking player's
    character, so the game running that tavern - another's - never had him there. It's given to everyone's character.
  (Protocol 43: everyone needs this version to play together.)

- **Fixed: after some quest steps the players at the same spot were in different versions of it** (each other's
  location "IN" - the brewery's carriage after Verren, the old troll's map). A quest that makes a world-map tile anew -
  often as another room (the brewery, Leif's camp, Alda's cabin, the troll's tower, the Venemist camp, Kromm's bandit
  farm) - did so in the game of the player it happened to only. It's made anew in everyone's now.

## 0.4.8

- **Fixed: a client's Wormhole mark vanished a turn after it was cast.** The client's copy of the enemy had its effects
  made the host's after a moment, which took the mark's debuff off - and with it, the mark. Effects our own player put
  on a copy are ours to keep now, and the mark taking its target back is sent to the game running the place.

- **Fixed: a client's quest reward left nothing in the host's reputation history.** The reputation itself was shared,
  but the entry saying what earned it (the settlement's reputation log, in the journal) stayed in the client's game.
  It's shared now too.

- **Fixed: entering a place another player was already running could crash the game at the end of a turn** ("REAL
  argument incorrect type undefined" in o_enemy_pass_hive - the Mannshire orchard's beehive). A unit the owner doesn't
  have is removed from the others' games, and its passive skills were left behind, reading a unit that's gone. Needs
  StoneForge 0.9.9, which removes them with it.

## 0.4.7

- **Fixed: entering the caravan camp failed to take the caravan's state ("Packet receive failed: SEHException ...
  DsMap.AssignFrom"), so a client's camp upgrades never reached the host** - the game had destroyed a map it nests in
  the caravan's data and left it marked. Needs StoneForge 0.9.8, which replaces such a map instead of reading into it.

- **Fixed: town NPCs stayed hidden in the morning for whoever wasn't running the place** (the market's merchants
  after the host slept, the client in the village). The game hides a town NPC for the night and shows it again when it
  comes out; the copies in the other players' games were moved back but never shown. Whether each is hidden is now
  copied too.

- **Fixed: "ESCAPE CONTROLLER ERROR: Instance (o_stash_inventory_right) doesn't exist!"** - when someone else opened
  the caravan's storage, ours was destroyed outright, which left it on the game's Esc list. It closes the game's own way
  now.

- **Fixed: loading the host's save lost the skills on its hotbar, and could put its player in the corner of the
  room, out of bounds.** The host's save is written again a moment after the game writes it, with everyone's
  characters - and it was written from the game's data as it was by then, not as it was saved: the hotbar's skills
  are names only while the game saves, and the player's position is cleared as the player's made again. Now the save
  the game wrote is read back and only StoneshardMP's own part of it changed. (The host's checkpoint, and where the
  others' are placed, come from that save too.) Saves written before keep the problem: save again to fix them.

- **Fixed: a client's fatigue never went down** - only the host can sleep, and when it did, only time passed for the
  others. Now they rest with it, as the game rests a sleeper: fatigue, health and energy restored, pain eased, hunger
  and thirst grown over the hours. A client in the same place as the host's bed rests as the host did (that bed's, that
  inn's rates, and the vigor after); one elsewhere rests at the plain rates, without the morale and sanity a bed gives.
  (Protocol 42: everyone needs this version to play together.)

- **Fixed: the second player to leave the inn crashed** ("Packet receive failed: SEHException ... OurPlayer.ReadState",
  then "array_get :: Index [1] out of range [0]"). Reading our player's animation row and shadow handed one of the
  game's arrays back to it every frame, and once that reference was lost the read broke the game. They're read only when
  the player's sprite changes now (and kept otherwise), and a failed read keeps the last. StoneForge 0.9.6 also refuses
  a lost reference rather than passing it to the game.

## 0.4.6

- **Fixed: a building's entrance unlocked with its key locked itself again** (the granary - the Osbrook mill's barn -
  and any locked house or stable). The other players' games never saw it unlocked, and the place's saved state is the
  game running it, so it was saved locked and the key was needed every time. An entrance one player unlocks is now
  unlocked in every game there, and saved so.

- **Fixed: "stoneshardmp threw in Tick" (SEHException in OurPlayer.ReadState), and the crash it led to** - travelling,
  or arriving where another player was ("array_get :: Index [1] out of range [0]" in o_cameraController, or in the
  units' render atlas). Reading our player's animation row and shadow read past the end of the game's arrays when
  they were shorter than usual; that's an error in the game, and it left the game's error handling broken, so the
  next array read anywhere crashed it. Those reads stay within the arrays now.

- **Disarming a trap shares its XP**, as a kill does: every player in the same place within 20 tiles of the trap gets
  its XP, not only the one who disarmed it, with the actions log saying who did. (Protocol 41: everyone needs this
  version to play together.)

- **Fixed: Planar Exchange cast by a client didn't swap on the host.** The host saw the caster and the enemy on the
  same tile, and then pushed the enemy aside, so the caster saw it jump next to them. The swap now goes to the host,
  which trades the two units' places as the caster's game did - an enemy with the caster, or two enemies.

- **The others see more of a player's spells**: the one-off animations a player's spells and skills make - Planar
  Exchange's flash on each of its targets, the cast over the caster - now show in the other players' games too. (The
  arcane particles and the screen's ripple are drawn straight to the screen, so they're still only the caster's.)

- **Fixed: a follower recruited for the caravan wasn't in the camp, and talking to Verren failed**, when another
  player was already at the camp. Each game copied the camp's people from whoever got there first - whose camp had
  been built before the recruit - so the new follower was taken out. The camp's people (Verren, the quartermaster, the
  followers) are each game's own now, made from the caravan's shared state.

- **Fixed: the host's game crashed when a client went into an inn again** ("I64 argument is unset", for
  o_village_standing). A town NPC coming back from the inn's other floor goes through one of its doors; when none of
  them was in the room, the game had nowhere to put it and stopped. It comes back where it started instead now.

## 0.4.5

- **Fixed: the host's Respawn made everyone reload.** Respawning after the host dies reloads only the host's game now,
  back at its checkpoint; the other players carry on where they are, as if the host had gone somewhere else. (The log
  now also says where the host landed after respawning, to track down reports of the host coming back where it died.)

- **Fixed: a client saw an enemy die ("Poacher dies") that was still alive in the host's game.** Damage the client
  didn't deal - a bleed or poison ticking, fire or acid underfoot - could kill the client's copy of the host's enemy
  on its own, with its death message (and its XP), before the real one; then the enemy came back. Only the client's
  own hits count on the host's enemies in the client's game now - the rest the host's game deals, and the client gets
  the enemy's health from it.

- The Join address is no longer on StoneshardMP's settings page: Join Game asks for it, and still remembers the last
  one you typed.

- **The port is typed now**, in a number box on StoneshardMP's settings page (digits only, 1 to 65535) instead of a
  slider. Needs StoneForge 0.9.5 or newer.

- **Fixed: the game crashed entering a place another player had changed** ("Data structure with index does not exist"
  in o_roomEntityLoader) - e.g. the Black Boar Inn after a client dropped an item there, for the client rejoining
  and the host going in. Since 0.4.1 a place's saved state sent between games was sometimes written in a form the
  game can't read (characters like ' escaped as codes). It's written as the game reads it now, and a place already
  saved that way is put right as it loads (and before each save). One that still can't be read loads as it was
  built instead of crashing - logged.

## 0.4.4

- New versions now go up on Nexus Mods the moment they're released on GitHub.

## 0.4.3

- **Fixed (again): the "scr_effect_create ... Struct/global handles cannot be persisted as instances" error in
  combat** ([#4](https://github.com/StoneForgeTeam/StoneshardMP/issues/4)). 0.4.1's fix told a struct from a unit by
  asking for its object, which didn't work, and as the error came with every effect, StoneForge paused the mod after
  three - multiplayer stopped mid-fight. Anything that isn't a unit is now never taken for one, wherever an effect's
  maker or target is looked at; the same for the dialogue window's.

- **Lower ping through Steam, and other players no longer teleport.**
  - Steam connections now use Steam's newer networking (Valve's relay network, or straight between the PCs when
    Steam can manage it) in place of its old peer-to-peer, whose relays could add a lot of ping.
  - The tunnel no longer waits ~15 ms at each end before passing a packet on (Windows' coarse timer), and packets go
    out every 5 ms instead of 15.
  - Other players are drawn a tenth of a second behind, gliding between the positions they've had, so late packets
    followed by a burst look like a steady walk instead of stopping and jumping. Real jumps (doors) still snap.
  - Dev tools' steam line shows each Steam player's ping and whether the link is relayed or direct. Protocol 40.

## 0.4.2

- **Your saves are protected**, with StoneForge 0.9.4 or newer (StoneForge does it): every save the game writes over
  or deletes is backed up first (`%LOCALAPPDATA%\StoneShard\StoneForge\save-backups`, the newest 20 per character),
  and after a mod's error the save being played is kept and you're asked whether to leave without saving.

- **Saves are checked before they're written.** Item lists that point at nothing - in containers, fires' cooking
  pots and corpses, here or in any place's saved state - are taken out before the game saves, so a save can't keep
  what crashed the cooking window or loaded as the wrong items. What's taken out is logged.

## 0.4.1

- **Steam invites join.** Accepting a friend's invite in Steam - their lobby invite (Invite Friends), Steam's own
  Invite to Game, or Join Game on the friends list - now joins their game, from the main menu: no Join a Friend, no
  address. With Stoneshard not running, accepting starts it and joins once the main menu's up; accepted while you're
  playing, it waits till you're back on the main menu. (Hosting now sets the host's Steam "connect" to its lobby, so
  every Steam invite carries it.)

- **Fixed: an error box on hitting someone** ("stoneshardmp threw in scr_effect_create ... Struct/global handles
  cannot be persisted as instances"). Some effects are made from inside one of the game's structs, and our check of
  whether an effect was our player's doing tried to compare that struct with our player as an instance. A struct is
  never ours now, without the comparison.

- **Digging graves is shared.** A grave (or a buried stash) dug in one game stayed whole in the others. Each dig now
  counts in every game where players are together - two digging the same grave add up - and when it's dug out it's
  dug out for everyone, and what's in it is shared like a chest's. The digger alone pays for it: the shovel's wear,
  the sanity, the crime if a guard sees.

- **Fixed: "bool argument is unset" in o_village_standing, crashing the game** - e.g. one player going through the
  mill barn's door while the other was outside. Where a follower's game has no NPC of its own to match one of the
  owner's, it makes one, which never gets what the room's own code gives the NPCs it places (is_work); when the place
  became that player's to run, the NPC's own work routine read it and the game stopped. Made NPCs get the game's
  default now, and so does each one handed back to its own AI.

- **Fixed: the game crashed opening the cooking pot of a fire another player had used** ("object_get_name argument 1
  incorrect type (undefined)", from o_craftingFoodMenu). The game keeps a fire's pot - and a container's or a corpse's
  loot - as a list of its own item lists, by their numbers, and a location's or a corpse's state went to the other
  games with those numbers as they were: in another game they're nothing, or some other list. The items themselves are
  sent now, and made again as that game's own. A world saved with the bad numbers already (a host's keeps the places
  others last had) loses those items as their container's opened, instead of crashing. Protocol 39.

- **Fixed: an error box ("stoneshardmp threw in Tick", SEHException) for host and clients.** Another player's move
  passes a share of a turn's time in your game; when that took the clock over an hour, the game's hourly updates ran
  with no instance behind them and crashed inside the game. The time passes as your player now, as the game's own
  turns do.

## 0.4.0

- **Joining through Steam.** Hosting with Steam running opens a friends-only Steam lobby; friends pick **Join a Friend**
  on the Multiplayer screen, which lists the Steam friends hosting, and join with no address and no port forwarding -
  through Steam, by Valve's relays where there's no direct route. The host has **Invite Friends** (Steam's invite
  dialog). It's the same LiteNetLib connection as joining by address, its packets carried as Steam peer-to-peer
  packets (Net\Steam: the game's own steam_api64.dll, called directly). Joining by address works as before. Accepting
  an invite from Steam's overlay doesn't join yet: use Join a Friend.

- **Settlement situations are the host's.** A town's fair, pilgrimage, rut, rats, reinforcements and its economy are
  rolled every day at random, and were rolled in every game - so a fair (its stalls, traders, music, the lantern by
  Osbrook's inn) could be on in one game and not another. A client in the host's world rolls none now; the host sends
  every village's as they change. As in one game, a settlement shows a change when it's next entered. One packet (69);
  protocol 38.

- **Fixed: Osbrook's blacksmith hammered behind his anvil in a follower's game.** While he works at it his own AI hides
  the anvil's front so he's seen; a follower's copy has no AI, so it covered him. It's hidden and shown with his pose now.

- **Thrown bombs where players are together.** A Smoke Bomb, Nistrian Flame Flask, Spider Blood Flask or Deathstinger
  Jar bursts in its thrower's game; the others only saw the bottle vanish. Now their games show and sound the burst where
  it landed - the smoke's puff, the acid's splash, the flame flask's sparks, scorch and hole, the breaking glass - for
  show only: the smoke, fire and acid pool it leaves already come with the ground effects, and its hit with combat.
  **Fixed: a follower's Deathstinger Jar let its swarm out in the follower's game alone,** where it was then taken away
  as a unit the area's owner hadn't got. The owner lets the swarm out in the same cell now, and everyone gets it with
  the owner's units. Two packets (67, 68); protocol 37.

- **Shared ground effects.** Where players are together, fire, acid, smoke and poison clouds, blood and lava follow the
  area owner's: what's missing in a follower's game is made, what the owner hasn't got is taken away, and each takes the
  owner's turns left, so it ends when the owner's does. What a follower's own player makes (a fire bomb, an acid flask,
  a smoke cloud) is made on the owner too. Copies don't spread on their own: a cloud's spread comes from the owner's. A
  place's own (a dungeon's lava) is in every game already and isn't sent. Protocol 36.

- **Crimes reach the owner.** A follower who hits one of the owner's town NPCs (a blow, an arrow, a thrown item)
  commits the crime on the owner too: the NPC counts it toward its warning, then the faction's crime is set, the guards
  are called and the town turns on the players, as in single player. The NPC's "stop that" warning is shown to the
  follower who did it, not the owner, and fighting on from it counts. The follower's own game keeps its own crime record
  (wanted, jail). The guards still head for the owner's player first. Protocol 36.

- **NPC conversations: one player talks or trades at a time, others listen in.** Talking to an NPC another player
  is talking to opens a listener's window instead: the game's dialogue window showing the talker's conversation as
  it goes - the NPC's line, the talker's last answer, and their answers greyed out - with [Stop listening] (or Esc).
  It shows exactly what the talker's game shows, so the random greetings and answer variants, and answers that depend
  on that player's quests and reputation, are theirs; the listener's game never starts the conversation itself, so
  nothing is said, rolled or flagged there, and closing it takes no turn. It closes when the conversation ends. An NPC
  someone is trading with can't be opened (you're told who's trading); two players starting at once, the first keeps
  it. An NPC in a conversation or trade stays put on its turns. A speech cloud bobs over a player who's talking or
  trading, and over their NPC. Protocol 36.

- **Dev tools for the mod's contributors** (`mod.json`'s `contributors`): Ctrl+Shift+M opens a window, on the menu
  and in the game, with tabs for the session (players, versions, pings, places, how fresh their state is), the area
  (its owner and followers, and what each feature is holding), the unit under the mouse (object, cell, health, AI
  state, sync ids, the ground effects and items on its cell), network traffic (totals, rate, the biggest packet types,
  the latest packets, and a simulated delay on what we send), a desync check (our units against the other games'
  here, differences listed and marked on the map), a log, and tools: sync ids over units, the cell under the mouse,
  the debug dump, starting the place's syncing over, teleporting (to the mouse, to a player) and passing a turn.
  Every tab can be copied to the clipboard. Two packets (50, 51) for the desync check; protocol 36.

- **Fixed: the white flag over a fleeing unit only showed in the owner's game.** The icons the game puts over a unit
  for its state - the flag when it flees, the "!" when it's alerted, threatening, suspicious - come from its AI, which
  is off for a follower's copies. They're copied with the owner's units now.

- **Fixed: a town NPC turned hostile could still only be talked to in a follower's game.** Its hostility to the
  players (`is_player_enemy`, what the game goes by to attack an NPC on a click rather than talk to it) is copied with
  the owner's units now, so followers get the attack cursor and can fight it.

- **Fixed: NPCs couldn't break a follower's runic boulder.** They broke the owner's copy, but the caster's game took
  that as a lost copy and sent the boulder back, whole. Now the owner tells the caster, whose boulder breaks as the
  game breaks one (its end animation, the caster's Runic Power put right). The same for stone spikes.

- **Dying in the host's world sends a client back to the last save - the host's.** Each time the host saves, every
  player's character as it is then becomes their checkpoint, placed where the host saved (kept in the host's save; a
  player not saved yet has the character they joined with). When a client dies, the game's death plays, and everything
  they picked up since the checkpoint - in their bag or worn - drops where they fell, for anyone to pick up: quest items
  and keys stay in the world, and nothing they still had is doubled. Amounts count: a stack (arrows, coins) drops only
  what's more than the checkpoint had, and a bag (a moneybag's gold, a backpack) drops with only what's new in it. Worn
  cursed gear drops too. The death screen offers only Respawn (back as
  their checkpoint, at the host's save, the world loaded in place) and Disconnect (back as their checkpoint next time).
  The world itself doesn't go back.
  - **The host dies the same way**, against its own checkpoint (its last save): what it picked up since drops, and its
    death screen has Respawn (the world as it is now reloaded in place with the host as it was at its last save; every
    client's character is asked for first, so they come back as they are), Load (the game's save menu - everyone loads
    it too) and Disconnect (stop hosting without saving). Respawn needs the world to have been saved once. Protocol 36.

- **A better-looking lobby.** The main menu's player list is a lobby in the middle of the screen: a card for each player
  with the portrait of the character they'll play (its avatar, as the save menu shows it - dim for a new character),
  their name, that character's name, level and class, its world slot and their ping - the host's card first. The host
  sends each slot's avatar and class with the list, so clients see them too.
  Swap is a dropdown now: the host picks which slot's character each player plays, each slot named by its character -
  slot 0 too, the host's own (the host takes the client's, as when it picks another slot for itself).

- **Fixed: a town stayed hostile after a player died there.** In the game, dying reloads the save, from before the
  trouble. Now a death calms the place it happened in (the game's own scr_villagePanicOff: its NPCs neutral again, the
  players off their enemy lists - on whoever runs it, and from there everyone's copies), and the host puts that
  faction's crime record (wanted or dead-or-alive, crime status, penalty, attacks counted) back to its last save's.
  Protocol 36.

- **Only the host sleeps, and everyone sleeps with it.** A client's bed (and jail bed) only tells them the host is the
  one who sleeps - the world's time is the host's. When the host sleeps, every client fades to black with it ("<host> is
  sleeping...") and fades back in when the host wakes, at the host's clock: the hours slept pass for them too. A client
  in the same place as the host's bed wakes with the same vigor (Freshness) the host's sleep gave it. A host's
  fast travel sends its clock the same way, without the fade. Protocol 36.

- **The host's save puts everyone where the host saved**, as a save at a bed puts its player there: loading it, or
  joining a world from it, every client starts at the host's spot, not wherever they stood as it was saved.

- **Fixed: a trap one player disarmed could still be triggered by another.** A spent trap - disarmed by anyone, or
  already sprung - is now disarmed in every game there (shown spent, off the marks grid), as discoveries were already
  shared; a player arriving later is told too.

- **Fixed: one player's torch or lantern didn't light the others' screens.** Each player's light - its radius, colour
  and brightness, from the game's own light effects - goes with their party info, and their stand-in carries the same
  light, so it lights what's around them in everyone's game.

- **Recipes and schematics are the party's.** One player learning one (reading it) teaches everyone in the world; a
  player coming in later learns what the others know. Each game says who taught it what.

- **Fixed: enemies could end up on a player's tile.** The owner's turn could walk a unit into the cell a follower had
  just stepped into, before it knew. Now the owner moves its unit to a free cell beside it, and a follower never puts
  one of the owner's units on its own player's cell meanwhile.

- **Summons belong to their caster.** An Astral Phantasm, a Mana Crystal: the caster's game runs it, and everyone
  else shows a stand-in for it - its own sprite, or, for a phantasm (a copy of its caster made in their game only),
  the caster's look in arcane violet. Before, a follower's summon was taken out of its own game, and an owner's
  phantasm showed only particles elsewhere. Its hits go to the owner as its caster's do, and the owner's units
  attacking its stand-in are played out against the real one in the caster's game. Protocol 36.

- **Fixed: a player's moves in another place moved the units where you are.** Every player's move was a world turn
  in every game, units and all - fighting in the inn, another player walking outside kept the inn's enemies moving.
  Now a move is a turn only in the place it happened; elsewhere only its share of the time passes, and the clock stays
  the same for everyone.

- **One caravan for the whole party, the host's.** Its state - the tile it's on, its movement cooldown, upgrades,
  followers (loyalty, perks), events, camp and appearance - is kept alike in every game: anyone's upgrade, recruit or
  event reaches everyone. Its storage (all four tabs, and the fodder in it) too, one player in it at a time - anyone
  else opening it is told who's using it. Only the host moves it (riding with it, or sending it by pigeon); when it
  arrives, players at its old camp come along to the new one, and the travel time passes for everyone. (The host's
  sleep fade no longer shows for the caravan's trips.) Protocol 36.

- **A follower's skills and spells hurt the owner's enemies.** Only an attack's hit reached the owner before: a
  Fireball, a weapon skill's extra damage, a summon's spell or a throw only hurt the follower's copy, and the owner's
  next roster put it back. Now whatever a follower's own doing takes off one of the owner's units - its player, its
  summon, or their spell, skill or projectile, through the game's damage (scr_simple_damage) - goes to the owner as a
  hit, with the kill if it was one. And the effects those put on the owner's units (a burn, a slow, a stun from a
  spell) go to the owner too, not only an attack's.

- **The owner's enemies hear a follower.** A follower's noise - its steps, fights, breakages, spells - was only
  heard in its own game, by copies with their AI off, so it woke and alerted nobody. Now its own noise is made on the
  owner too, from its stand-in, so the owner's units turn, investigate and wake as they do for the owner. (Being seen
  already carried over: the game's sight is vision range and line of sight, which the stand-in shares, and it carries
  the follower's light.) Protocol 36.

- **One stock per trader for the whole party.** Each game kept its own goods and gold for every trader, so an item
  one player bought was still for sale to the other (one-of-a-kind items included), and selling didn't use up the
  trader's gold for anyone else. Now, when a trade ends, the trader's stock, its gold, the unique items already bought
  from it and its restock state go to everyone, and every game uses them instead of its own. For a trader in a town
  you haven't been to since, the stock is kept until you arrive, so the trader doesn't roll new stock of its own.
  Restocks follow the shared clock. Protocol 36.

- **Shared cooking pots** (from the GML version). Campfires, firepits, hearths and the caravan's pot keep what's in
  their pot the way a chest does, and now they're shared like chests: one player cooks at a fire at a time (anyone else
  is told who's cooking), and what they leave in the pot - or taking the pot away - reaches the others when the window
  closes. Lighting or putting out a fire shows for everyone at once. The caravan camp's foraging harvest and chicken
  coop were already shared as part of the caravan, so what one player gathers there is gone for everyone. Protocol 36.

- **Gathering is shared where players are together.** Herbs, mushrooms, sticks, stones and the other things a place
  starts with lying around, and berry bushes and nests, were each player's own until the place's save was passed on, so
  two players could pick the same plant. Now picking one removes it (or leaves the bush bare) in everyone's game at
  once, and when players come together, whoever runs the place sends what's left, so anything already picked is gone
  for the newcomer too. Protocol 36.

- **Claw traps and caltrops are shared, and they only catch enemies.** A trap a player set down (or caltrops they
  threw) only existed in their own game, so a follower's trap caught nothing and nobody else could see it. Now the
  place owner's game has the real ones and everyone sees them: set, sprung, re-armed, used up or picked up. A follower
  setting, re-arming, disarming or picking one up does the same on the owner. Players' traps never hurt a player, their
  own setter included. Protocol 36.

- **A follower's hunting net holds the owner's enemies.** The game makes a net the target's own effect rather than
  the thrower's, so a follower's net only held the copy in its own game. Now it's put on the real enemy. Protocol 36.

## 0.3.0

- Built against StoneForge 0.9.0. `mod.json` lists the mod's contributors, for StoneForge's development tools.
  Corpse and placed-object syncing use StoneForge's `Gm` wrappers in place of raw GameMaker calls.

- Apply forced-move animation interruption on the area owner, and repair follower sprite/speed divergence even
  when the owner's last-sent animation is unchanged, so knocked-back NPCs agree about their work/idle pose.

- Play the runic boulder dismissal animation when a synced copy is removed, without repeating caster buff or damage effects.

- Fix spell replicas expiring after one turn: normalize event handles before checking replica identity. A stale
  placed-object roster can no longer remove or strip the owner from the caster's live boulder or stone spikes.

- **Shared placed objects.** Campfires, crafted tents/bedrolls, runic boulders and stone spikes follow the area
  owner's roster. Followers send placements and removals; spell replicas leave caster effects and expiry to
  the caster's game. Includes off-screen objects, arrival catch-up and ownership handoffs. Protocol 35.

- Keep the lobby players panel out of the way while the Load Game picker is open; restore it when the picker closes.

- **Shared corpses.** The area owner's death corpses are copied to followers, including appearance, decay and
  butchering loot. Follower-only death corpses are removed; room-placed corpses are left alone. Protocol 34.

- **Shared trap discovery.** A trap spotted by any player becomes revealed to everyone in the same area. Discoveries
  catch up when another player arrives; off-screen traps are revealed when they reactivate, without triggering or disarming them.
  Protocol 33.

- **Fixed: players on the same dungeon floor had different floors.** Each game worked out the same floor seed from the
  world seed, and the game seeds its generator with it to build the floor. But the generator was then put back to
  random once the seed script returned (StoneForge's `Game.WithSeed`), so the rest of the floor was each game's own.
  It's left seeded now, as the GML version did, so every game builds the same floor.
- **Fixed: NPCs doubling where players were together.** A follower applies the owner's units a few a frame. In a big
  place like Osbrook, the owner's next list came before it finished, and each new list started it over. So it never
  got to the end, where the units the owner didn't send are removed. Now a list that arrives mid-way waits its turn.
  Also, a unit with no twin on its exact cell is matched to the nearest one of the same kind within a few cells, instead
  of a new one being made beside it: an NPC that wandered a step in one game used to end up as two.
- **Fixed: a client asked for the host's whole world again at every room change**, because the game is briefly between
  rooms then. The host resent every place, and its older copies of places the client had just been in came back. It
  asks once now, as it comes into the host's world.
- **Shared breakables.** Where players are together, crates, barrels, furniture and everything else that can be broken
  have one health pool. Damage one player does comes off everyone's copy, so two players hitting the same crate add
  up, and once it breaks it breaks for everyone, with its own debris and noise. When players come together, the
  place's owner sends what's been damaged or broken there since it arrived. Something that's off screen gets the news
  when it comes back on screen. Protocol 32.
- **Shared chests.** Where players are together, chests, barrels, tombs, corpses and other containers have one set of
  contents for everyone there (StoneForge's `Containers`). Before, each game kept its own, so two players could loot the
  same chest and something stashed by one wasn't there for the other.
  - A container someone has open is theirs until they close it. Another player who tries to open it is told who's
    looking in it, in the game's log, and it stays shut for them.
  - Closing one sends what's in it to the others, whose copy becomes that. One they'd never opened counts as opened,
    with that loot, so it isn't rolled again.
  - When players come together, the place's owner sends every container it has opened, since the others' copies may be
    older. A container that's off screen gets its contents when it's next on screen.
  - A player's own stash chest isn't shared live: each player has their own (below).
- **World player slots** (as Divinity has them). The host's world keeps the other players' characters by slot (1, 2,
  and so on) instead of by name, so two players with the same name don't share a character. Each player plays the slot
  of the order they joined in. On the main menu, the host's player list shows each player's slot and has **Swap**,
  which moves a player to the next slot, trading places with whoever has it. Swap works while the player is still
  waiting to be let in, before the host is in its world. A character kept by name in an older save moves into its
  player's slot the next time it's saved.
  - The host can play another slot's character too. **Swap** on the host's own row picks the slot (0 is its own), on
    the main menu before loading. The next save the host loads trades the two characters and their stashes in the save,
    so the host plays that character and whoever plays that slot gets the host's. If the slot has no character in that
    save, the host plays its own.
  - Under each player in the list: their slot and its character's name and level ("slot 1: Arna, level 5"),
    or "new character" if the slot has none. On the main menu that's from the save picked to play; in the host's world,
    from the world as it is. The host sends the list to everyone when it changes, so clients see it too. Protocol 31.
  - **Hosting, a save is picked before it's played.** Continue picks the last save played, and a save clicked in Load
    Game's list is picked, not loaded. The player list says which save it is, and shows the slots and characters from
    it while everyone chooses. **Play** then loads it. New Game still starts straight away, since a new world has no
    characters to choose from.
- **Each player has their own stash in the chest by the bed** (`o_player_chest`). The game keeps a chest's items with
  its place, and places' saves go between games, so whoever left last decided what was in it: after a reload, only one
  player's items were there. Each player's stash is now kept on its own in the host's world, by world slot, place and
  chest. It's put in the chest just before that player opens it, and kept as theirs when they close it. A client's goes
  to the host, and comes back with the host's world when the client joins. A stash from before this is the host's; a
  client's starts empty.

## 0.2.0

- **Fixed: a player joining a world the host hadn't saved since making it crashed while loading.** The world map's
  fog is only written into the save data as the game saves, so the joining game got none and its world map failed to
  load it. The host writes it in now (StoneForge's `WorldMap.Save`) before sending the save.
- A door opened or shut goes to the others at once (StoneForge's `Doors.OnChanged`), where before each game compared
  its doors every few frames and could miss one opened and shut again in between. Saving a location as we leave it
  uses StoneForge's `Locations.OnSaved`.
- **Map markers are shared** (from the GML version). Everyone in the world has one set of markers on the world map.
  When a player places one or takes one off (StoneForge's `MapMarkers.OnPlaced` / `OnRemoved`), the whole set goes to
  the others, whose markers become those; an open map's change on the spot. A client joining gets the host's markers
  with its world. Protocol 27.
- **Area ownership** (from the GML version): where players share a place, whoever got there first runs it, not always
  the host. Each game runs the place its player is in; where two or more are together, one owns it (its units, loot,
  fights and rounds are the real ones) and the others follow it. The owner keeps the place for as long as it stays,
  then the earliest of the rest takes over. The host decides and tells each client who runs its place when that
  changes, and every second. Protocol 26. This fixes NPCs duplicating and respawning when players came and went:
  - The host arriving where a client had been took the place over with its own, older save of it, so what the client
    had killed came back. The client keeps running it now, and the host follows.
  - A client's copies of the host's units stood frozen (AI off, out of its turns) after the host left. Leaving the
    follower role hands them back: their AI is on and they take their own turns again (StoneForge's
    `Units.ReturnToTurns`).
  - A new owner rebinds the same units instead of making new ones.
  - Whoever leaves a place last sends its copy of the place (what's dead, taken, opened) to the others, even if
    they followed someone earlier. Before, a client that had once followed the host there never sent its copy, so
    what it did there after the host left was lost.
  - Shared rounds are run by the place's owner, and a follower's actions don't move the place's units a second
    time.
- **Fixed: the game crashed when another player left your place** - during a round, or on your next move once their
  units were yours to run again. Their stand-in stayed in the list of units the game runs each turn, and the units
  that had fought it still had it as their target; once it was destroyed, the units' turn read a unit that was gone.
  The stand-in is kept out of that list now, as the GML version did, and taken out quietly (StoneForge's
  `Units.Remove`): out of the grids, the turn list and its faction's list, with its effects, without its Destroy
  event, and with every unit's references to it cleared. Units handed back drop references to units that are gone
  too. (Its faction's list was what crashed the game when bandits were handed back: they looked there for players to
  fight.)
- **Doors are shared** (from the GML version). A few times a second each game compares its place's doors with how they
  last were, and one opened or shut - by a player, or by an NPC or enemy - opens or shuts in the other games there the
  game's own way, with its animation and sound. A door a player opened is unlocked for the others too (they had the
  key, or picked or broke the lock). When players come together, the place's first player (the host if it's there)
  sends all its doors and the others' match them; a door off screen gets its change when it's next on. Protocol 25.
- Cells and world-map tiles are StoneForge's `Cell` and `WorldTile` throughout, in place of `(x, y)` tuples: a player's state, the units' moves and rosters, following, the party frames' compass, and the shared world's tiles. (Packets are unchanged.)
- **Time goes by at one player's pace.** Every player's move is a world turn, and a turn lets 30 seconds pass, so with
  more players the day went by that many times as fast. A move now lets 30 seconds pass over the number of players in
  the world: 15 with two, 10 with three. What's left of a second carries to the next move, so it still adds up
  exactly. A shared round keeps its 30 seconds (everyone acts, then the world takes one turn), and sleeping,
  travelling and the like let their time pass as ever.
- `mod.json`'s `"stoneforge"` is `"latest"` while in development: any StoneForge loads it. A release names
  StoneForge's newest release, which it was built against, in its `mod.json` and notes. It fails if the mod needs
  StoneForge API that isn't released yet.
- **The game's code comes through StoneForge's API now, not the mod's own calls into it.** About 80 distinct direct calls
  to the game's scripts and functions were replaced by StoneForge's `Units`, `UnitEffects`, `Player`, `Combat`,
  `Factions`, `Draw`, `Blackout`, `GameDialogs`, `Journal`, `Contracts`, `Doors`, `Turns`, `Steam`, `SaveData`,
  `Locations` and `WorldTile`. The mod's own `UnitGrid` is gone; its code is StoneForge's `Units` now.
  - What's left is meant to be: a test of the game's JSON decoder in the debug dump, loading the host's save from
    memory, a unit's highlight refresh, the thief's wine check, and one check that a data structure still exists.
  - The Disconnect confirmation is StoneForge's `GameDialogs.Confirm`, so it no longer hooks the Esc menu's Exit
    button. Its Yes runs `Rooms.ToMainMenu(save: true)`, the game's own Save & Exit, which the host's wait for
    everyone's saves still holds.
- Needs StoneForge's next release (these APIs aren't in 0.5.0).

- **Who's in the game is on the main menu.** While you're hosting or in a game, the middle of its left edge lists everyone: you first,
  then the others, with the host marked and each player's ping. Alone as the host, it says players can join on the UDP
  port.
- **The host can kick a player** from that list: **Kick**, then **Sure?** within 3 seconds. The player's game closes
  the connection with "The host removed you from the game", the others see them leave, and the host's status says they
  were removed. (They can join again.)
- **No more Players & Settings window.** Its settings duplicated StoneshardMP's page in the Mods window, where they all
  are (name, join address, name tags, party frames, port, player limit), and its player list is the panel above. The
  Multiplayer screens lose the button.
- Following stops on a click on the world, now also not when the click is on a mod's UI (the party frames, the turn
  carousel...): StoneForge's `Mouse.ClickedWorld`.

## 0.1.0

The first release of StoneshardMP on StoneForge: co-op for Stoneshard, the host and up to 7 other players in one world,
over LiteNetLib (UDP).

- **Hosting and joining** from the main menu's Multiplayer screen. The host keeps everyone's save: a client joins with
  its character from the host's world, or makes a new one on the host's world map.
- **One shared world:** the same areas and dungeons from the world seed, what's dead, taken or opened, the host's
  weather and clock, ground loot, quests, reputation, dialogue flags, crime records and contracts.
- **Other players' characters** with their equipment, movement, attacks, spells and effects, name tags, and Follow from
  their right-click menu.
- **Combat together:** a client's attacks, knockbacks and status effects count on the host's enemies, enemies fight
  clients, and kill XP is shared with everyone nearby.
- **Turn-based rounds** when anyone's in combat, with the turn order carousel.
- **Party frames** for the other players: health, energy, level, effects, and a compass needle to them.
- **Saving and loading** through the host: when the host loads a save, everyone reloads into it in place, and the
  host's saves have everyone where they are. Disconnect in the Esc menu.
- Needs StoneForge 0.5.0 or newer.

## Development history

The versions before the first release, while StoneshardMP was ported from the GML version to StoneForge.

### 0.24.2

- **Only what a client's own player does to the host's units goes to the host.** 0.24.1 sent every move and effect on
  a client's copies, whatever made it. Copies on the world map moved by the game's own code went to the host as
  "moved unit 39 to 384,53". The enemies' own No Retreat buff, which refreshes itself every step, went as a flood of
  "put o_b_no_retreat on unit N (a refresh)", over a hundred of them.
  - Moves are sent only inside the client player's own attack, or a knockback whose owner is its player (o_knockback,
    from an attack or a skill; scr_knockback is now hooked).
  - Effects are sent only inside those, or when their owner is the client's player (a skill's).
- **The host no longer drops everyone.** The host's quest-trigger hook (scr_everyPlayerTurnQuestTriggers) threw
  "Instance … no longer exists" when the instance calling it had been destroyed while its own event was still running.
  After three in a row, StoneForge paused StoneshardMP on the host, which stopped its networking, and the client timed
  out. When the caller is already gone, the hook now leaves the game to run its own triggers, unshared, for that call.

### 0.24.1

- **Knockback and status effects from a client's actions happen in the host's world too.** Before, only an attack's
  damage went to the host. A client's knockback moved its copy of the enemy, but the host's enemy stayed put; a stun
  or bleed stayed on the copy, and the host's enemy kept acting. The two games' enemies then drifted apart. Now the
  client watches the game's own scripts for these, whatever caused them (an attack or a skill):
  - **A unit moved to another cell** (scr_change_coordinat: knockback, pull) goes to the host as UnitMovedPacket. The
    host moves the real unit there if the cell is free there.
  - **An effect created** (scr_effect_create) **or refreshed** (scr_effect_update) on one of the host's units goes to
    the host as UnitEffectPacket. The host puts it on the real unit with the game's own scripts (its immunities and the
    target's fortitude), from the client's stand-in. It counts as that player's part in the kill.
- **The host's roster carries each unit's visible effects**, with their durations. A client's copies get the same
  effects: missing ones are made, durations are set, and ones the host doesn't have are taken off. So effects from the
  host's own attacks show on clients too.
- **A client's copies are put back where the host has them** whenever they differ. Before, a copy was only moved when
  the host's cell changed, so a copy that moved on its own was never corrected. After a client's own move or effect,
  its copy is left alone for 1.5 seconds while the host catches up, so it doesn't snap back and forth.
- New packets 32 (UnitMovedPacket) and 33 (UnitEffectPacket); protocol 24. scr_change_coordinat, scr_effect_create and
  scr_effect_update are now hooked, so the first start after updating rebuilds the game data.
- Still to come: skills' and spells' damage.

### 0.24.0

- **Combat between players' games.** Each game resolves the fights its own character is in - it has the real stats,
  gear, buffs and skills - and the host's enemies are the real ones:
  - **A client's attacks count in the host's world.** The client rolls its attack as the game does - hit, dodge,
    block, crit, with its own weapon - against its copy of the host's enemy, and the host deals the damage to the real
    one, as from that client. Whether it dies is the host's to say: the client's copy stays alive until the host's
    update says it's dead, and its corpse and loot come from the host.
  - **Enemies fight clients.** On the host, a client's stand-in is in the game's "Player" faction list, so enemies
    hostile to the player chase and attack it as they would the player, and turn on a client who hits them. Their
    attack isn't resolved on the host: the client's game has its copy of the enemy attack the client's character, with
    its real armour, dodge and block.
  - **Kill XP is shared**, as in the GML version: when any player took part in a kill (hit it), every player in that
    place within 20 tiles gets its XP, each scaled by their own level against its tier as the game does, with the
    game's kill line in the log. The host is counted in the enemy's damage list if only a client hit it, so it gets its
    share from the game's own death code.
  - The host logs each hit ("<player> hit unit N (<object>): X damage, Y health left"); the client what it sent, and
    the XP for a kill.
  - Still to come: skills and spells, status effects, a client knocked out or killed.
- **Shared turn-based rounds are back** (from the GML version). Where two or more players are in the host's place and
  any of them needs turns - in combat, bleeding to death (their bleeds would take them to 0 before they stop and health
  comes back), or on fire - play goes in rounds: each player in turn, in slot order (the host first), one action each,
  then the enemies, all together.
  - Until it's your turn, and once you've taken it, your character counts as busy: no walking, attacking, skipping or
    using anything.
  - The host's enemies wait until every player has acted (the host's own action is held from setting them off), then
    all move. A client's action isn't a world turn of its own meanwhile.
  - Whoever hasn't acted in 30 s is skipped, so nobody holds a round up for good.
  - **The turn order carousel is back**, under your status effects: whose turn it is in the centre, who's next to its
    right and who just went to its left, turning as the turn moves on; the enemies' portrait is the nearest enemy after
    you. Below: YOUR TURN / <NAME>'S TURN / ENEMIES' TURN, and why play is turn-based. It always shows whose turn it is
    now (the GML version stepped through each turn for a moment, and fell behind quick rounds).
  - The host logs each round, who's acted and who was skipped; a client each round it's in.
- **Follow another player is back** (from the GML version): "Follow" on their character's right-click menu ("Stop
  following" while you do).
  - Whenever your character is standing still and they're more than a cell away, it walks to the free cell next to
    them on your side, as a click on the ground would - so in a round it goes on your turn.
  - When they leave your place, you go out the way they did: the door, stairs or entrance nearest where you last saw
    them (through it, or walked to and through, as the game's own Exit), or across the edge of the area; then on
    following them there.
  - It stops on a left click on the world in your own window (not on the UI), when an enemy's after you, when you lose
    them, or when they leave the game. It goes on while your game's window is in the background.
- **A crash when players stood next to each other is fixed.** Another player's character took their cell in the
  game's position grid even when your own character (or an area unit) was there for a moment, overwriting it; the game
  then crashed when it read that cell. It only moves onto a free cell now (or its own), as the GML version did, and
  catches up once the cell's free. And it's put on its cell at once rather than walked there: a walking unit clears the
  cell it leaves as it starts - which, after two players came through the same door onto the same cell, was yours.
- **A crash when a player came into a place another was in is fixed.** The units the host doesn't have are taken out
  of the other player's game without their Destroy event, and the effects on them (a stun, No Retreat...) were left
  behind pointing at a unit that was gone; the game crashed reading their target. They go with the unit now, as in
  the GML version - and with another player's character when it goes.
- Enemies go after another player's character again: it was marked ignored by enemies every step, undoing the combat
  change above.
- Needs the StoneForge release with `ContextMenus`.
- Protocol 23.

### 0.23.0

- **Party frames are back** (from the GML version), down the right edge of the screen: one per other player, in the
  game's own look.
  - Each frame has the game's tooltip frame, the HUD's health and energy bars and digits (to the thresholds' caps), and
    the player's head as the portrait.
  - It shows their name, their level ("Unconscious" when they're out cold) and their status effects, harmful first, as
    half-size icons to the left of the frame.
  - A compass needle points at them, with a label:
    - In the same place, the label is how many moves away they are.
    - In another world-map area, the needle points that way and the label is how many areas away ("3a").
    - In another room or dungeon floor of the same area, there's no needle: the label is "in", or their floor ("F2").
  - A gold tab at the screen edge slides the frames away and back, and remembers it. There's a "Party frames" setting
    to turn them off.
  - The frames are StoneForge UI elements on its new HUD layer (ModUI.Hud). They sit under the game's windows
    (inventory, map, dialogue), as before. A click on a game window over them goes to the window, and they hide with
    the HUD and in cutscenes.
- **Changes from the old frames:**
  - The distance is in moves (diagonals count as one, as the game moves), not straight-line tiles.
  - A frame pulses red while that player's health is under 30%.
  - Players whose state has stopped coming for 5 seconds show greyed out with "no word", rather than frozen as they
    were.
  - Another floor shows which one it is ("F2"), not just "in".
  - Hovering a frame shows the player's level, whether they're fighting, and their ping.
  - What the frames need goes as a PartyPacket (id 26, protocol 22): level, head, the caps, combat, effects. It's sent
    only when something changes, plus every 3 seconds and to a newcomer at once. Before, it went every half second.
    Effects go by object name, not index.

### 0.22.6

- **The Mods button stays on the main menu after multiplayer.** The Multiplayer screens put the menu back with
  MainMenu.RestoreButtons, which undoes everyone's changes since startup, the loader's Mods button included. They now
  undo only their own (MainMenu.UndoChanges). StoneForge also counts its own buttons as part of the startup menu now.

### 0.22.5

- **No flash of old gear when a player comes in.** On joining, or after a reload, a player now sends its look before
  its first position, every time. Before, positions went every other frame but the look only every 30 frames, and only
  when it changed. So for up to half a second the others drew the player in what it wore before the reload: a bow it
  had since dropped, for example.

### 0.22.4

- **The save top-up works when characters arrive mid-save.** The client's fresh character came in while the host's
  save was still running, and the host had its player hidden for a few frames. So the host held the character as
  "pending", wrote nothing, and dropped it when the save was loaded. Now a held character counts toward the top-up, the
  host keeps it once it's back in its world, and then it rewrites the save. Before, the rewrite ran when the character
  arrived.
- The host's request after a save no longer needs its player visible, only save data.
- New log lines: "Saved <slot>/<save>: asking N player(s)...", and "...character kept (held until we were back in our
  world)".

### 0.22.3

- **The client's character goes to the host with where it really is.** The host's log showed the client's refreshes
  arriving, but every one said the end of the intro (r_taverninside1floor, 481,507). Before reading its character, a
  client now checks each character section of its save data against the game's live one (global.characterDataMap
  and the rest: what scr_savegame writes to). Any that differ get relinked, and the client logs which.
- Each refresh logs what was sent next to where the player really is, to compare.
- **The black screen while the host loads says what's happening**, from the join status: "<host> is loading a save...",
  "Receiving <host>'s world...", "Received <host>'s world - loading...".
- A world that arrives damaged during a reload doesn't leave the client stuck on black: it goes back to the main menu.

### 0.22.2

- **The host's saves have every client where they really are.** Right after the host writes a save, it asks the clients
  in its world for their characters. When they arrive (within 5 seconds), it writes that save's data again with them.
  Before, a save only had what the last 20-second refresh had sent, so it could have a client back at an old spot.
- **The host loading a save fades clients to black at once.** The screen stays black while the host loads, and the
  host's world then loads in place behind it. The game's room change fades it back in. Before, clients played on in the
  old world until the reload suddenly began.
- The host logs where each client's character is as it keeps it, to check positions in the log.

### 0.22.1

- **A host loading a save no longer kicks clients to the main menu.** They stay in game. Once the save is up, the host's
  world loads in place with each client's character as that save has it: a fade to black and back.
  - New WorldReloadPacket (id 25) in place of HostLeftPacket for this; protocol 21.
  - The host lets nobody in until the loaded save has been up and calm for half a second. Before, it could answer with
    the world it was leaving.
  - A client with no character in the loaded save goes back to the main menu to make one.
- **The host's saves have where the clients really are.** A client in the host's world sends it its character every 20
  seconds, outside busy moments. It runs only the game's save step (scr_savegame), with no fade and nothing written
  here. Before, a client's character only went to the host when the client saved. A loaded save could put a client back
  where it last saved, such as next to Verren after the new-character intro.
- The host's Save & Exit request uses the same refresh instead of a client autosave.

### 0.22.0

- **Only the host loads a save.** A client's Esc menu has no Load Game: its own saves aren't the host's world.
- **When the host loads a save, everyone comes back into it.** That's from its Esc menu's Load Game, or the main menu's.
  - The clients go back to their main menus without saving, as when the host leaves its world, and ask again. Once the
    save is up, the host sends each their world with their character as that save has it.
  - Characters still coming from the world being left are dropped while it loads, along with any held for a world not
    yet up. Otherwise a client's character from the old world would overwrite the loaded save's.

### 0.21.2

- **The host's Esc menu has Disconnect too**, in place of Save & Exit while it hosts in its world. It asks with the
  game's confirmation, then runs the game's Save & Exit: it waits for everyone in its world to save, as before, and saves
  the host's game. Back on the main menu it stops hosting, which sends every client back to their main menu.

### 0.21.1

- The client's Esc menu button is **Disconnect** rather than the game's Exit. It asks with the game's own confirmation,
  sends the host our character (the game's Save & Exit, its save going to the host), goes back to the main menu, and
  leaves the session there - rather than staying connected on the menu.

### 0.21.0

- **A client's Esc menu has Exit, not Save & Exit**, while it plays the host's world (or makes its character for it),
  with StoneForge's new EscMenu: it keeps no saves of the host's world. Its Exit (the game's, with the game's
  confirmation) still sends the host its character first: confirmed, it runs the game's Save & Exit, whose save goes to
  the host and isn't written here. So the host has where the client got to, not just its last autosave. Back to the
  game's menu otherwise.

### 0.20.0

Two quest gaps from the GML version filled, with StoneForge's hooks on functions inside another script's file:
- **The vineyard thief's wine counts as anyone's.** The wine check (scr_npc_lines_vineyard_thief_check_wine) is hooked:
  while the quest triggers run, it says yes if another player holds the thief's wine. So the player without it no longer
  winds his quest back. Before, the check was out of reach: when another player had the wine and we didn't, that turn's
  quest triggers were skipped altogether, for every quest.
- **Gwynel's house cutscene steps are shared.** Verren walking there, the door, down to the lab and off to camp
  (scr_rewards_find_guinnel_1-7 and _door_1-3) move, animate and hide NPCs and open doors, which only works on the game
  running the area. A client's step is also made on the host when it's in the same place, so the host's Verren - the
  one everyone sees - does it. Its quest progress was shared already. Not the steps that pay out or count searches.
- Shared calls can be made only where they should be (`Share(..., madeHereIf)`).

### 0.19.13

- The debug dump (Ctrl+Shift+D), with the profiler on (Ctrl+Shift+P), has its whole last second: every part of every
  mod, where the overlay shows ten. That's average and worst ms a frame, runs a frame, and ms a run.

### 0.19.12

- The world turn run for another player's action sets one skill's alarm 10, not every skill's. All it does
  (o_abilities' alarm 10) is set global.skill_can_cast again, the same global for every skill, and none of o_skill's
  children does more. Setting an alarm is a slow call into the game (about 14 µs), and there are hundreds of skills: it
  was about 2.5 ms a step.
- The profiler splits the check that a turn can go in: the world, a cutscene, the player locked, the player's own turn.

### 0.19.11

- The profiler splits the world turn a game runs for another player's action into its parts: the check that it can go
  in, the game's world turn (scr_global_turn), the skills' cooldowns, and the units' turns (alarm 4).

### 0.19.10

- The host's unit roster costs a client less, and no longer in one go:
  - **Spread out:** it's applied 12 units a frame over the next frames (a newer roster starts over), and the tidying
    up - ours out of our turns, units the host didn't send removed - once it's all done. Before, it was all at once, up
    to 22 ms in one frame.
  - **Twins found from a table:** a unit we haven't bound finds its twin in a table of our unbound units (object and
    cell) made once a pass. Before, it searched every unit, reading each one's cell, for each unbound unit, on every
    roster.
  - **Grids found once:** moving a unit uses the controller and grids found once a pass, its position read once, and
    skips the big-unit scripts for a unit of one cell (they do nothing for one). Whether a unit is big is read once.
  - **Highlight on a new sprite only:** the highlight (scr_set_hl) is set again only when the unit's sprite changes,
    which is all it reads.
  - The profiler lists the parts: a unit applied, a unit bound, the tidying up.

### 0.19.9

- A client taking the host's clock writes just the seconds when that's all that differs, as before 0.19. Since 0.19.0,
  every host tick set the whole time (Time.Set), which also works the time of day out again. Minutes passing still go
  through Time.Advance, and a jump through Time.Set.
- (The host's "clock" in the profiler is mostly the world turn it runs for a client's step: the game's own turn for
  every unit, the same work its own steps cost.)

### 0.19.8

- Fix: the client stuttered every few frames where the host's NPCs are. Applying the host's unit roster took about 55 ms
  each time (up to 76 ms), 11 ms a frame on average, by the profiler. For every unit it wrote all its values, ran the
  game's highlight script, moved it through the grids, read its object again, and walked the turn list.
  - Now only what changed since the last roster is written.
  - The highlight runs again only then (not for a frame moving on), and the grids only when the unit's cell changed.
  - A unit's object is read once, and the turn list is walked only when a unit is new or the list has changed.

### 0.19.7

- Timings go to StoneForge's profiler (Ctrl+Shift+P): each feature's frame, the network, and the loot and area units
  received are listed under StoneshardMP. Its objects' events are timed by StoneForge itself. The mod's own Timings
  class and its log lines are gone.

### 0.19.6

- Fix: the loot sync slowed both games to about 24 fps. On the host it took 17 ms a frame (about 70 ms each time it ran),
  and on the client nearly 20 ms. Every few frames it asked the game, for every ground item, whether it's persistent and
  whether it's static, though neither ever changes. For an off-screen item each read walks the room's deactivated
  instances (thousands), and the client woke each static one to read it.
  - Both are read once per item now.
  - Checking whether known items are gone only asks the game about those not seen on the ground in the same tick.
- Timings also split out the loot packets received and the host's units applied on the client.

### 0.19.5

- Timings: while in a session, every 10 seconds the log has how long each part of the mod takes per frame (`Timings
  (host, 24 fps, per frame): loot 3.10ms (0.3/f), ...`). That covers each feature's frame, the network with what its
  packets do, and other players' and effects' object events. It's for finding what slows a game down.

### 0.19.4

- Fix: a client couldn't join a world where a dungeon's name has an apostrophe ("Bernarhof's Cenotaph"): the host's
  world arrived "damaged". The world sent to a client is written with its text as it is. System.Text.Json's default
  escaping (`'` for ', `<` for <...) made the game's json_decode give up on the world map's section, so the
  client stayed in its own copy of the map, waiting.

### 0.19.3

- With a kept unreadable world (0.19.2), the debug dump also tries the game's json_decode on it: whole, without
  System.Text.Json's escaping, and section by section, to the log.

### 0.19.2

- The debug dump's input line also shows StoneForge's hold on the game's input: its typing flag (hotkeys and key-bound
  clicks held off) and where its invisible mouse blocker is.
- A host's world that arrives unreadable is kept (`%LOCALAPPDATA%\StoneShard\stoneshardmp-unreadable-world.json`), and
  the log says why it didn't read.

### 0.19.1

- The debug dump (Ctrl+Shift+D) has an input line: what decides whether the player can act and the game shows its cell
  cursor and path. That's scr_is_cutscene's conditions (the cutscene controller, the UI hidden, the screen faded), a room
  change, a dialogue, the player's locks and turn alarms, and the world clock's input phase.

### 0.19.0

Protocol 20. No GML left: everything the mod did through its own GML or hand-rolled helpers now uses StoneForge's API.
Needs StoneForge 0.4.0 and its CharacterLook.
- **Ground loot** (`Features/Loot/LootSync.cs`): the 19 GML loot functions are C#, using `GroundItems`. That covers
  culled items, an item's saved state, and making one from it, and a throw's flight replayed. The loot tables (sync ids,
  bindings, drop tokens, marks) are C# dictionaries instead of GML globals. Matching the owner's loot against a
  follower's goes through the ground once per snapshot or diff, not once per item.
- **Area units** (`Features/Areas/AreaUnits.cs`): the roster snapshot and its apply are C#. Moving a unit through the
  game's grids, and removing one quietly, are in `UnitGrid` (also used for other players' units). The host's units go
  by sync ids of their own on the wire, and the bindings start over in a new place.
- **Other players' looks**: `CharacterLook` reads ours and builds theirs with the game's compositor (it replaces
  `OurPlayer.Look` / `Build`). The look's JSON is StoneForge's, hence the new protocol.
- **Where we are**: `WorldMap.Place`, the same string as before.
- **The shared world** (`SharedWorld`): tiles through `WorldMap`, locations through `Locations` (export, store, the
  copy list), the save data through `SaveData`.
  - Seeds are drawn with `Game.WithSeed`: tile seeds have the same values as before. A dungeon's floor seed and special
    floors are rolled under it too. Before, the special floors put the generator back to the floor seed's start,
    replaying its numbers. A dungeon's lists now go whole as JSON.
- **Joining** (`JoinSave`): `SaveData` (the character's sections, the players' characters as a mod map), `Game.IsBusy`
  for the calm moment, and `Rooms` for a new character and for going back to the menu.
- **Save names** (`SaveNames`): `SaveSlots.OnInfoSaving` and `SaveSlots.SetTitle`. StoneForge hooks scr_slotMapSave
  itself.
- **The clock** (`GameClock`): `Time` - a small gap passes with `Time.Advance` (as the player), then the clock is set to
  the host's exactly. The turn check uses `Game.IsCutscene`.
- **Contracts** (`ContractData`): `DsList` / `DsMap`, and a contract is copied in place with `DsMap.AssignFrom`, at any
  depth. Before, a nested map was copied shallowly, and a slot that changed kind kept its old mark.
- The debug dump lists what's around in C#, and counts the ground items (off screen too) in place of the old culling
  check.
- Gone: `GameData.cs` (the Ds, InGame and GmJson helpers) and the `GML` folder.

### 0.18.3

- Needs StoneForge 0.3.0 (off-screen instances, and hooks on undeclared scripts refused at load).

### 0.18.2

- The debug dump (Ctrl+Shift+D) checks StoneForge's new off-screen instances against the loot GML they're to
  replace. Its first line counts the room's ground loot by `Instances.All(o_loot, includeCulled: true)` and by
  `MpLootAll`, how many are culled and whether their built-ins read, and which of MpLootAll's are missing from
  StoneForge's list.

### 0.18.1

- The world turn and a new player object's setup are C# too, with StoneForge's new alarms (`instance.Alarm[n]`):
  the turn is held while the player's own (alarms 1 and 4) is under way, and sets the skills' alarm 10; a player
  object's alarm 2 (o_enemy's stat setup) is stopped. 27 GML functions are left: the loot sync, the area units, moving
  a player's unit through the grids, and the debug dump.

### 0.18.0

- Most of the mod's GML is C# now, using StoneForge's new arrays and structs (GmArray, GmStruct): 43 of its 73 GML
  functions. Nothing changes in game, and the protocol stays 19.
  - Joining (`Features/Join/JoinSave.cs`), with the save data's JSON handled by System.Text.Json.
  - The shared world (`Features/World/SharedWorld.cs`): tile and dungeon seeds, locations, tiles, the world copy and
    the weather. Floors a dungeon rebuilt are counted in C#, not in a game global.
  - Contracts (`Features/Contracts/ContractData.cs`), save names (`Features/Saves/SaveNames.cs`) and the clock
    (`Features/Clock/GameClock.cs`).
  - Our player (`Features/Players/OurPlayer.cs`): its state, look and resistances, and building another player's
    sprites. Its state is now a `PlayerState` straight away, worked out once a frame, where seven features each read
    and parsed it every frame.
  - `GameData.cs`: small helpers for the game's ds_maps and ds_lists, its instances, and values as JSON.
- Still GML: the loot sync and the area units, which go through every ground item or NPC every few frames (off-screen
  ones too, which StoneForge can't list from C# yet); the world tick and anything setting an alarm (`alarm[n]` wasn't
  reachable from C#: 0.18.1); the debug dump; and moving another player's unit through the game's grids, which the area units
  GML uses too.

### 0.17.1

- A client's arrows and bolts no longer lose their ammo. An arrow drops it by its target, far from the shooter, and
  the loot sync only counted loot turning up next to the client as the client's own drop - so the client removed it
  as loot the host doesn't have. An arrow's landing spot now counts too, for a moment after it lands
  (MpLootShotSpot), and so does an item the client throws (marked its drop while it's in the air).

### 0.17.0

Protocol 19. Contracts are shared, ported from the GML version's contract sync (ContractSync, ContractPacket).
- The host's contracts: a client in the host's world makes none of its own (they're made at random over time in
  every game) and has the host's. A client coming into the host's world gets a full copy.
- Twice a second every contract (every kind, and every one handed out) is compared with what was last sent, and the
  changed ones go to the others: taken, progress, targets, completed, handed in. They're copied in place, so the
  journal, the diary and the contract's dungeon see the change, and a taken contract goes into the others' journal.
- Deadlines count on the host's clock alone while playing together, paused while any player is at the contract's
  dungeon. A contract failed on the host's clock fails for everyone: listed as failed, the morale hit, its quest items
  gone.
- A village's contract counts (out, completed) are shared calls, and a dungeon's contract values now come with the
  dungeon (0.15.0 held them back): a contract's index is the same in every game.

### 0.16.0

Protocol 18. One story for everyone in a world, ported from the GML version's quest sync (QuestSync).
- Shared calls: every call to a script that changes the shared story goes to the others, who make the same call, so
  their quest book, journal and reputation log update the game's own way (SharedCallPacket). That's the ten quest
  scripts (start, progress, complete, failed, fields, timestamps, discard, complete-until, next target, dismiss),
  settlement reputation (its tile filled in where the caller stands), dialogue flags (what's been said, offered,
  settled), a location's flags, and a faction's crime record (status, penalty, attacks, state, time). Calls made
  while applying one aren't sent back.
- Shared quest items: both games run the quest triggers every turn and every hour, and they check *our* character
  for the lost plane, the black tablet's key and relic, 1000 gold (the abbey contract) or the thief's wine. The
  player without it wound the quest back. While the triggers run, "has it" now means anyone in the world has it
  (QuestItemsPacket: who passes which check, sent as soon as it changes).
- Not yet: the Gwynel house cutscene steps the GML version also shared, and contracts.

### 0.15.0

Protocol 17. Dungeons are shared whole.
- A dungeon's values on its world-map tile all go to the others now, not just its four layout values: its saved floor
  graphs (a floor one game has built is rebuilt from that exact layout in the others), which rooms dropped what,
  whether its boss is alive, whether it's open, its reset timer, the trapgate's cage, its mob levels, its size, tier
  and faction. Its contract (whether it has one, its NPC and boss, complete) stays in each game until contracts are
  shared: the contract is an index into each game's own list.
- They go out when one is set, and whenever a player leaves a location (a dungeon floor's graph is filled in place,
  with nothing to hook). The reset timer, which counts down every hour on every dungeon alike, only goes with other
  changes.

### 0.14.2

- Tidied up: each feature has its own folder under `Features` (Players, Effects, Menu, Areas, Clock, Join, Saves,
  World, Loot, Debug) and namespace (`StoneshardMP.Features.<Folder>`), and the packets are grouped the same way under
  `Net\Packets`. Nothing changes in game.

### 0.14.1

Protocol 16.
- Dropped items fly for everyone. Loot goes out the moment it appears, with its throw if it's still in the air (where it
  is, the tile it's landing on, its speed and gravity), and the other game flies its copy along the same arc to the
  same tile, with the landing sound and dust. Before, it only went out once it had landed, and popped in.
- A client's own drop no longer vanishes and comes back. It goes to the host in the air, with a token; the host throws
  its copy along the same arc, and when that comes back with the token the client's own item becomes the shared one.
  One the host doesn't bring back within 5 seconds is removed.
- Loot is checked every 4 frames instead of 12, so throws are caught early in their arc.

### 0.14.0

Protocol 15. Live ground loot, ported from the GML version's loot sync (LootSync, LootPacket).
- Where the host and clients are together, the host's ground loot is the real one. A client arriving gets the host's
  list: what it has from the same save is matched up, the rest made from the host's data, and anything else removed.
  After that the host sends what changes every few frames: new loot once it has landed (drops, kills), and loot that
  left (picked up by anyone).
- A client's pickups go to the host, which removes the item too. A client's drops go to the host, which makes them;
  they come back as the one shared item, where it landed on the host. A drop is only counted as one when it turns up
  next to the client right after the game's "dropped" line, so the game swapping an item for a new one (food going
  off) can't multiply items. The host takes at most 10 drops a second from a client, against a runaway loop.
- A player's place now includes the world-map cell. Neighbouring areas of the world map are built in the same room,
  so players (and NPCs, and loot) in two different areas were treated as together.

### 0.13.2

- A multiplayer world's saves are named for who plays in it rather than for the host's character: the Load Game
  screen's header for its character folder reads e.g. "FailMelon, Friend (1)" - the host, then every player whose
  character the host keeps. A world becomes a multiplayer one the first time it's saved while hosting, and stays one;
  its names are brought up to date with each save. (The GML version's scr_mp_slot_players_set / scr_mp_slot_title.)

### 0.13.1

- A client is only in the game for the others once it plays the host's world. While it makes its character it's on
  a copy of the host's map, where the same rooms are somewhere else, so the host used to see it standing beside them
  in the tavern intro. Until then it sends no position (the others have no Player object for it).
- The same goes for the world clock: a client making its character no longer gives the host a world turn per action,
  and doesn't take the host's clock in its intro.

### 0.13.0

Protocol 14. The shared world is back, ported from the GML version's world sync (WorldSync, WorldDataPacket).
- **Same layout:** an area's layout seeds (first visit or respawn) and a dungeon's floors (layout, and which floors
  are special) come from the world seed instead of a random roll. Every game in the same world builds the same area
  and dungeon. This applies solo too, so areas a host builds before anyone joins are the ones others will find. A
  dungeon floor the game rejects and rebuilds counts the attempt, so it doesn't rebuild the same floor forever.
- **Same contents:** when a game leaves a location it was running, its saved state (what's dead, taken or opened,
  and its flags) goes to the others, who keep it as their own save of that location. A client that followed the host
  in a location doesn't send it: the host's copy is the real one. Tiles whose seeds or dungeon layout are set go out
  too.
- **Catching up:** a client coming into the host's world asks for the host's copy of the world, every location's
  state and every world-map tile, sent a few a frame.
- **Weather:** a client in the host's world takes its weather and fog instead of rolling its own.

### 0.12.4

- Ghosts are now called players. Another player on your screen is the game object `o_stoneshardmp__player`
  (was `o_stoneshardmp__ghost`), written as `Players\Player` and `Players\PlayerManager` in C#, with GML helpers
  `MpPlayerBuild`, `MpPlayerInitialize` and `MpPlayerUnitMove`. Nothing else changes, and the protocol stays 13.

### 0.12.3

- A client making its character when the host leaves now goes back to the main menu too. The game refuses a room
  change mid-conversation or mid-cutscene (the new character's intro at Osbrook's tavern is both), and the return
  was tried only once. It's now retried each frame until it's under way, and no save is kept meanwhile.

### 0.12.2

Protocol 13.
- The host leaving its world sends everyone in it back to the main menu (HostLeft). There they wait, and join again
  automatically when the host plays again (Continue, Load Game or New Game).
- The host's Save & Exit first has everyone in its world save (SaveRequest). Each client autosaves, which sends its
  character to the host. The exit waits for all of them, up to 15 seconds, so the host's exit save holds everyone's
  latest characters (the GML version's SAVE_ALL / exit hold).
- A host that's gone (Stop Hosting, connection lost) also sends a client in its world back to the main menu.
- Characters a host receives while out of a world (made alongside its new game, or saved as it left) now replace
  what its next world has for those players, since they're newer.

### 0.12.1

- A client no longer waits for the host to finish making its own character. As soon as the host's new game has its
  world seed (before its character creation), the waiting players start making theirs alongside it, on the host's
  world map. A character finished before the host's world is ready is kept on the host and let in once it is (the
  GML version's `mp_host_new_game`).
- The host's New Game, while hosting, goes straight into the Adventure with permadeath off. The prologue is a world
  of its own, so it's left out.

### 0.12.0

Protocol 12. The host keeps everyone's save, as the GML version did: a client has no save data of its own.

- Joining: once in, a client asks to join the host's world. It waits on the main menu (the status says so) until the
  host presses Continue, New Game or Load Game; the client's Joined screen has no Play buttons of its own.
- The host's world has a character for that player: the host sends its world (its save data, with that character in
  it and the host's dialogue progress added) and the client loads it, as a save of its own would load.
- It hasn't: the client goes straight into a new game (Adventure: the class picked at Verren) on the host's world map
  (its seed). Its first save sends the character to the host and asks again, and it's let into the host's world.
- A client's saves are never written to its own disk: each sends its character to the host, which keeps it in its
  world's save data (`mpPlayersDataMap`) - saved with the host's saves.
- Saves and characters travel gzipped (JSON), in new packets: JoinRequest, JoinReply, JoinWorld, JoinCharacter.
- Not yet (from the GML version): the host asking everyone to save when it saves or leaves, re-joining when the host
  loads another save, and blocking a host's world from being loaded on its own.

### 0.11.24

- Diagnostics: Ctrl+Shift+D writes everything within 12 cells of the player (object, cell, sprite and frame,
  visibility, depth; units' state, animation flags, AI and sync binding) with the game's role, place and clock to
  `%LOCALAPPDATA%\StoneShard\stoneshardmp-dump-<role>-<process>.txt`, one file per game, to compare the host's and a
  client's view of an area.

### 0.11.23

- Fixed the host's game stopping on the first action a client sent: the world-turn readiness check (MpWorldTickReady)
  called the game's cutscene check with no instance, and that check reads `object_index`. It now runs as the player.

### 0.11.22

- World turns are back on (the on-move model): a player's completed action is one world turn for everyone.
  - A client's action reaches the host, which runs one idle world turn: time, upkeep and its units' turn loop. The
    area's units move, and AreaUnits streams them to the client.
  - The host's actions, and each turn it runs, send its clock to the clients.
  - A client in the host's area only takes the clock. Its units there are the host's, so it runs no AI of its own;
    that was what crashed the client in 0.11.14.
  - A client elsewhere still gives its own area one idle turn per other player's action. Turns are queued and run
    from the mod's tick once the world is ready, never inside the network handler.

### 0.11.21

- Multiplayer is a set of main menu screens again, as in the GML version, built on StoneForge's main menu layout:
  - **Multiplayer** (after Play): Host Game, Join Game, Players & Settings, Back.
  - **Hosting:** the game's Continue / New Game / Load Game, Players & Settings, Stop Hosting.
  - **Joined:** the same, with Leave Game.
  - The screen follows the session: it changes on its own when hosting starts or stops, a join succeeds, or the
    connection drops. The session's status shows under the menu meanwhile.
- **Join Game** opens a dialog in the game's confirm-panel frame: the host's address (remembered), Join and Cancel.
  Enter joins.
- **Players & Settings** (the journal-framed window, its frame put back): who's in the game; your name, the join
  address and name tags. Hosting and joining moved out of it into the menu.

### 0.11.20

Protocol 11.
- Synchronize the NPC animation-mode flag and render sprite used by scr_npc_change_animation, including work poses.

### 0.11.18

- Moved player-state binary serialization into StatePacket. Gameplay models no longer depend on the span wire reader/writer; all other packet payload serializers already reside under Net/Packets.
- Preserved protocol 9 and the existing field order.

### 0.11.17

Protocol 9.
- Migrated all packet contracts, connection data, and feature handlers to SpanReadWrite packet structs under Net/Packets.
- Removed PacketType and anonymous serialization callbacks; added envelope validation and bounded string reads.
- Verified round trips, Unicode, large rosters, truncated input, and trailing-data rejection.

### 0.11.16

- The Multiplayer window uses the game's journal frame, laid out as the journal: the tabs in its left pane, the page and the Host / Join / Leave / Close buttons in its right. It's built from StoneForge's reworked windows (any frame sprite).

### 0.11.15

- Disabled the on-move action-forwarding experiment after its receiving WorldTick handler closed the client; added full handler error logging for the next isolated diagnosis.

### 0.11.14

Protocol 7.
- Replaced the disabled 600 ms experiment with legacy-style on-move world turns: each player's completed action advances the other players by one safe idle turn through the host.

### 0.11.13

- Temporarily disabled the fixed-world-clock experiment after it caused a freeze. Ghost/effect/state networking remains enabled.

### 0.11.12

- Matched the legacy tick gate's input-phase behavior: queued clicks and context actions remain responsive while waiting for a world tick.

### 0.11.11

Protocol 6.
- Added the first host-authoritative, fixed out-of-combat world clock: safe idle turns and time are now driven by the host every 600 ms.

### 0.11.10

Protocol 5.

- Inspection now uses the other player's actual resistance values, instead of the Caravan Dummy template. Ghosts are
  labelled as players in that panel.

### 0.11.9

Protocol 4.

- Inspection now shows another player's live health and energy percentages. The ghost remains locally invulnerable
  until combat synchronization is implemented, so those values cannot be changed by unsynchronized local damage.

### 0.11.8

- Ghosts now start from the game's complete Caravan Dummy parameter record, allowing the normal inspection panel to
  read their type, stats, resistances, and other expected unit fields safely.

### 0.11.7

- Passive ghosts now have a remote-player name and description for inspection, and bypass the inherited enemy
  loot/corpse cleanup path when removed.

### 0.11.6

- Removed the training-dummy marker from ghosts as well. They are ordinary passive enemy-unit proxies, with no
  dummy-specific context actions.

### 0.11.5

- Ghosts now inherit directly from the enemy unit rather than the training dummy. This removes the dummy-only
  **Change protection class** right-click action while retaining passive unit collision and targeting behavior.

### 0.11.4

- Fixed passive ghosts inheriting the dummy unit's delayed stat-calculation alarm. Ghosts do not have (or need)
  combat stat templates until combat synchronization is implemented.

### 0.11.3

- Ghosts are now passive dummy units in their remote player's occupied cell. They use normal unit collision and
  targeting data, but stay neutral, invulnerable, and invisible to enemy AI until combat forwarding is added.

### 0.11.2

Protocol 3.

- Visual effects now travel with the player who made them: hit flashes, spells, projectiles, and effects such as
  burning or stun are drawn on the other games. They are sprite-only echoes, so they cannot deal damage, create
  further effects, or otherwise run game logic remotely.

### 0.11.1

Protocol 2.

- Ghosts: the other players in the same place as you (room, and dungeon floor) are drawn where and as their game draws
  them:
  - their look, built by the game's own compositor from their layers;
  - their shadow, and a name tag (Name tags setting);
  - smoothed for small moves and snapped for jumps.
- Your state goes out every other frame (unreliable, latest only), your look whenever it changes and to newcomers.
- The ghost is a StoneForge mod object (`o_stoneshardmp__ghost`). For now it's only a picture: it becomes a unit, which
  attacks and spells can target, with combat.
- Ctrl+Shift+G, the mirror test: your own ghost two cells to the right, to try it with one game.
- The mod has GML functions (`GML\`): reading the player's state and look and building a ghost's sprites need GML
  arrays, which StoneForge's C# can't hold yet.

### 0.11.0

The StoneForge port begins: StoneshardMP is now a C# mod on StoneForge, networked with LiteNetLib (UDP) in place of
GameMaker's TCP sockets. It's protocol 1, so it can't play with the GML versions (0.10.x).

- Session:
  - The host runs a LiteNetLib server (UDP port 7777 by default). Players get slots: the host is 1 and the others
    2-8, up to the host's Max players.
  - The host relays packets between players and stamps each with its real sender.
  - The handshake (protocol, version, name) rides on the connection request. A version mismatch or a full game is
    refused with the reason shown to the joining player.
  - LiteNetLib keeps the connection alive on its own thread, with a 30 s timeout, so a game frozen while loading
    doesn't drop out.
- Multiplayer window on the main menu:
  - Host, Join and Leave.
  - Your name (empty: your Steam name) and the host's address.
  - The players in the game, with their versions and ping.
- Settings on the mod's page in the Mods window: name, join address, port, max players.
- Needs StoneForge with trusted mods. It's a trusted mod, so it needs allowing in the Mods window.
