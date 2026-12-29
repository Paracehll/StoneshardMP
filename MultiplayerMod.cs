using System;
using StoneForge;
using StoneshardMP.Features.Areas;
using StoneshardMP.Features.Combat;
using StoneshardMP.Features.Rounds;
using StoneshardMP.Features.Clock;
using StoneshardMP.Features.Contracts;
using StoneshardMP.Features.Debug;
using StoneshardMP.Features.Breakables;
using StoneshardMP.Features.Chests;
using StoneshardMP.Features.Doors;
using StoneshardMP.Features.Torches;
using StoneshardMP.Features.Traps;
using StoneshardMP.Features.Corpses;
using StoneshardMP.Features.Placeables;
using StoneshardMP.Features.GroundEffects;
using StoneshardMP.Features.Bombs;
using StoneshardMP.Features.Crimes;
using StoneshardMP.Features.Talk;
using StoneshardMP.Features.Dev;
using StoneshardMP.Features.Death;
using StoneshardMP.Features.Recipes;
using StoneshardMP.Features.Summons;
using StoneshardMP.Features.Caravan;
using StoneshardMP.Features.Music;
using StoneshardMP.Features.Npcs;
using StoneshardMP.Features.Ores;
using StoneshardMP.Features.Trade;
using StoneshardMP.Features.Gathering;
using StoneshardMP.Features.Effects;
using StoneshardMP.Features.Join;
using StoneshardMP.Features.Log;
using StoneshardMP.Features.Loot;
using StoneshardMP.Features.Map;
using StoneshardMP.Features.Menu;
using StoneshardMP.Features.Party;
using StoneshardMP.Features.Players;
using StoneshardMP.Features.Psyche;
using StoneshardMP.Features.Quests;
using StoneshardMP.Features.Saves;
using StoneshardMP.Features.Sounds;
using StoneshardMP.Features.Vision;
using StoneshardMP.Features.World;
using StoneshardMP.Net;
using StoneshardMP.Net.Worker;

namespace StoneshardMP;

// StoneshardMP on StoneForge: co-op over LiteNetLib. A trusted mod (mod.json "trusted": true) - it needs the
// network, and brings LiteNetLib (lib\). Being ported feature by feature from the GML version (MSL), milestone by
// milestone; so far: the session - hosting, joining, players coming and going (Net\Session) - and the other
// players on our screen (Features\Players\PlayerManager) - each feature in its own folder under Features.
public sealed class MultiplayerMod : IStoneMod, ITickable
{
    private ModContext _context = null!;
    private Session _session = null!;
    private ItemWorker _worker = null!;
    private PlayerManager _players = null!;
    private PartyFrames _party = null!;
    private UiPlusClockHide _uiPlusClock = null!;
    private EffectManager _effects = null!;
    private AreaOwnership _ownership = null!;
    private AreaUnits _areaUnits = null!;
    private AmbushSync _ambush = null!;
    private CutsceneTriggerSync _cutsceneTriggers = null!;
    private SenseSync _sense = null!;
    private GridRepair _gridRepair = null!;
    private CombatFeature _combat = null!;
    private CrimeSync _crimes = null!;
    private TalkSync _talk = null!;
    private DevTools _dev = null!;
    private DeathSync _death = null!;
    private SleepSync _sleep = null!;
    private PsycheSync _psyche = null!;
    private RecipeSync _recipes = null!;
    private SummonSync _summons = null!;
    private CaravanSync _caravan = null!;
    private CaravanCommCutscene _caravanComm = null!;
    private LeifTraining _leifTraining = null!;
    private GamekeepersBrew _gamekeepersBrew = null!;
    private ShrineSync _shrines = null!;
    private CartTravel _cartTravel = null!;
    private CartRide _cartRide = null!;
    private LuteSync _lute = null!;
    private SoundSync _sounds = null!;
    private BattleMusic _battleMusic = null!;
    private MapFogSync _mapFog = null!;
    private MerchantSync _merchants = null!;
    private NpcDataSync _npcData = null!;
    private TurnRounds _rounds = null!;
    private TurnTime _turnTime = null!;
    private DoorSync _doors = null!;
    private TorchSync _torches = null!;
    private EntranceLocks _entrances = null!;
    private TrapSync _traps = null!;
    private SnakeTrapSync _snakeTrap = null!;
    private PlacedTrapSync _placedTraps = null!;
    private CorpseSync _corpses = null!;
    private PlaceableSync _placeables = null!;
    private GroundEffectSync _groundEffects = null!;
    private BombSync _bombs = null!;
    private ChestSync _chests = null!;
    private BreakableSync _breakables = null!;
    private OreSync _ores = null!;
    private PersonalStash _stash = null!;
    private WorldSlots _slots = null!;
    private SlotRoster _roster = null!;
    private MapMarkerSync _markers = null!;
    private WorldMapPlayers _mapPlayers = null!;
    private Follow _follow = null!;
    private MultiplayerMenu _menu = null!;
    private WorldClock _clock = null!;
    private DebugDump _dump = null!;
    private JoinManager _join = null!;
    private WorldSync _world = null!;
    private TransitGuard _transitGuard = null!;
    private LootSync _loot = null!;
    private GatherSync _gather = null!;
    private QuestSync _quests = null!;
    private BlackTabletRitualGuard _blackTabletRitual = null!;
    private ContractSync _contracts = null!;
    private SituationSync _situations = null!;
    private FrameLogSync _frameLog = null!;
    private ServerSettings _serverRules = null!;
    private ItemRetention _itemRetention = null!;
    private StatusLength _statusLength = null!;
    private NpcSimulation _npcSimulation = null!;
    private PoiUpdateTime _poiUpdateTime = null!;

    public void Load(ModContext context)
    {
        _context = context;
        // The mod's texts follow the game's language through StoneForge's localization: this folder's
        // Localization\<language>.json, read where they're used via context.Localization (the MP settings tab's
        // labels and its page's section titles, the Multiplayer screens and dialogs, the players' panel, Follow, the
        // session's and joining's statuses, the death screen, the party frames and turn order, and the sleep's black screen).
        var settings = new MpSettings(context.Settings, context.Localization);
        // The MP settings tab in the game's Settings menu (Esc -> Settings).
        new SettingsMenuIntegration(context, settings);
        _session = new Session(context.Manifest.Version, context.Log, context.Localization);
        // The one worker thread for the pure-CPU half of what the syncs send (Net\Worker): the game's thread
        // captures state into a job, the worker builds the packet's wire body, the game's thread applies and
        // sends it. Its first user is the ground loot's owner packets (LootSync).
        _worker = new ItemWorker();
        // The session's rules as the host's settings have them: the teamkill rule ("Teamkill" - none, players
        // block projectiles, or players harm players), "Enable Container Mutex Lock", "Player item retention",
        // "Status effects force turns", the rounds' "Turn timeout", the two lengths and their mode (automatic by the players now, or manual),
        // how much of what players sense is shared, whether only the host may sleep, and how long places take to
        // respawn ("POI update time"), are the server's to set - registered as the settings make them (MpSettings'
        // ServerRules) - and every game runs them as the host has them: the host's word out to the session as it
        // changes, to each player as they join, and into every game's settings as it's heard (ServerSettings).
        _serverRules = new ServerSettings(_session, settings, context.Log);
        _players = new PlayerManager(context, _session,
            () => settings.ShowNames.Value,
            () => _join.InSharedWorld,
            () => settings.TeamkillOn,
            // (Both colours are 0xRRGGBB as typed; the game's drawing reads its colours the other way about -
            // red in the low byte. ColorSetting.GameColour turns one into the other at the one place they're wired.)
            () => ColorSetting.GameColour(settings.AttackPlayerColor.Value),
            () => ColorSetting.GameColour(settings.HoverPlayerColor.Value),
            () => (NameplateMode)settings.NameplateEnabled.Value,
            () => settings.NameplateSize.Value,
            () => ColorSetting.GameColour(settings.NameplateColor.Value),
            () => settings.NameplateAlpha.Value,
            () => settings.NameplateOffsetX.Value,
            () => settings.NameplateOffsetY.Value,
            () => (PlayerSkillShow)settings.ShowPlayerSkills.Value);
        // A frame for each of the others: health, energy, level, effects, which way they are.
        _party = new PartyFrames(context, _session, _players, settings, () => _join.InSharedWorld);
        // UI Plus's own clock on the bottom panel, kept invisible while our setting says so (UiPlusClockHide).
        _uiPlusClock = new UiPlusClockHide(settings.HideUiPlusClock);
        // "Follow" on another player's right-click menu: walk after them.
        _follow = new Follow(context, _session, _players);
        // "Swap" on it: trade places with them, as the game's own swap with a character in the way does.
        new SwapSync(context, _session, _players, () => _join.InSharedWorld);
        _effects = new EffectManager(context, _session);
        // Who runs each place players share: whoever got there first; the others follow (units, loot, fights, rounds).
        _ownership = new AreaOwnership(context, _session, () => _join.InSharedWorld);
        _areaUnits = new AreaUnits(context, _session, _ownership, () => _players.ObjectIndex);
        // The wilds' road ambush: one fight, the place owner's - a follower's trigger asks rather than spawns.
        _ambush = new AmbushSync(context, _session, _ownership, _players, () => _join.InSharedWorld);
        // A story battle's cutscene trigger: the first player in is force-moved by it, later ones walk in freely.
        _cutsceneTriggers = new CutsceneTriggerSync(context, _session, _ownership, () => _join.InSharedWorld);
        // What each player senses here - the units they see or hear, told to the others: a unit no one here can see
        // or hear but someone else does gets the game's own "?" over it (or shows plainly, "Shared intel" full),
        // and another player out of our vision always has one (Vision\SenseSync).
        _sense = new SenseSync(_session, _ownership, _areaUnits, _players, () => _join.InSharedWorld,
            () => settings.SharedIntel.Value);
        _gridRepair = new GridRepair(context, _players);
        // (Nobody pushed across a cell while a round's turns are where everyone stands.)
        _players.RoundActive = () => _rounds.Active;
        // The action log: each frame's lines go to the others in the same place.
        _frameLog = new FrameLogSync(context, _session, () => _join.InSharedWorld, () => settings.ShowOtherPlayersLogs.Value);
        // Our sounds - a shout, a shot, a drawn bow - heard from our character in the others' games; and, replaying
        // the owner's unit's attack on us, the attack's sounds sent back to the owner's game (CombatSync).
        _sounds = new SoundSync(context, _session, _players, () => _join.InSharedWorld);
        // Combat where players are together: fights, noise, Determination's strikes. The teamkill rule's top level
        // governs whether one player's attack or spell may harm another (CombatSync sends it to their game).
        _combat = new CombatFeature(context, _session, _areaUnits, _ownership, _players, _frameLog, _sounds,
            () => _join.InSharedWorld, () => settings.TeamkillOn);
        _crimes = new CrimeSync(context, _session, _areaUnits, _ownership, () => _join.InSharedWorld);
        _talk = new TalkSync(context, _session, _areaUnits, _ownership, _players, () => _join.InSharedWorld);
        // One completed action is one world turn for everyone: a client's moves turn the host's world, the host's own
        // turn the clients' clocks (a place's owner moving its units, streamed to its followers by AreaUnits).
        // Shared turn-based rounds where players are together and anyone needs turns (in combat, bleeding out, on
        // fire, or - the host's "Status effects force turns" - worn by a status effect that burns turns), with their
        // turn order shown on the HUD.
        _rounds = new TurnRounds(context, _session, _ownership, () => _join.InSharedWorld, slot => _players.UnitOf(slot),
            () => settings.DotForcesTurns.Value, () => settings.TurnTimeout.Value);
        // Looking at a unit or another player is not an action: Explore still opens while another player has the turn.
        new InspectInRound(context, _rounds, _players);
        // The cursor over another player's stand-in: the game's attack cursor only where an attack may land, and in
        // the attack-player colour then (PlayerManager.MayAttackPlayers is the gate the attack itself sits behind).
        new PlayerCursor(context, _players);
        // (A screen of the mod's own where the game's HUD is - the game's one asks scr_is_cutscene every
        // frame, and its compiled body's variable read faulted in the engine once: crash #4; HudShowing
        // reads the same marks through guarded builtins. PartyFrames hangs on one of its own; a layer's
        // screens draw in the order they were made, as the elements did on the game's one.)
        context.UI.When(CutsceneGuard.HudShowing, UILayer.Hud)
            .Add(new TurnOrder(_rounds, _session, () => _players.ObjectIndex, context.Localization, settings));
        _clock = new WorldClock(context, _session, _ownership, () => _join.InSharedWorld, _ => _rounds.Active);
        // Anyone sleeps; everyone fades out with it, and wakes at the sleeper's clock - unless the host's rule keeps
        // sleep to the host alone ("Only the host can sleep").
        _sleep = new SleepSync(context, _session, () => _join.InSharedWorld, () => settings.HostOnlySleep.Value);
        // Recipes and schematics are the party's: one player learning one teaches everyone.
        _recipes = new RecipeSync(_session, () => _join.InSharedWorld);
        // Summons are their caster's: run in the caster's game, a stand-in for each in the others'.
        _summons = new SummonSync(_session, _players, () => _join.InSharedWorld);
        // Targeting: exclude multiplayer players (local and remote) from skill/summon auto-targeting; whether a
        // shot in flight may take a player on its line of fire as its target is the teamkill rule's call - its
        // middle level and up (MpSettings reads the levels off the choice).
        new TargetingSync(context, _players, _summons, () => _join.InSharedWorld, () => settings.PlayerInterceptProjectiles);
        // The psyche's enemy counts see only what fights us: a teammate's stand-in is out of them, so each player's
        // morale and sanity change on their own.
        _psyche = new PsycheSync(context, _players, () => _join.InSharedWorld);
        // One caravan, the host's: its state and storage kept alike, its storage one player at a time, moved by the host.
        _caravan = new CaravanSync(context, _session, _players, () => _join.InSharedWorld);
        // (Its people saved out of sight there - Verren gone for good, #107 -: placed anew.)
        new CampPeopleGuard(context);
        // Leif's Personal Training: whoever pays him for it trains the whole party - each player's training, the
        // payer's own included, their own local setting's (LeifTraining).
        _leifTraining = new LeifTraining(context, _session, settings, () => _join.InSharedWorld);
        // The gamekeeper's brew (Ranger Brew): whoever drinks it strengthens the whole party - the drink's own game
        // says it on once the drink is done, and every other gives its own player the buff (GamekeepersBrew).
        _gamekeepersBrew = new GamekeepersBrew(context, _session, () => _join.InSharedWorld);
        // The caravan's prayer altars: the host keeps which of the three (human, elf, dwarf) are built, and each game
        // draws its own race's in the camp (a client asks the host for them).
        _shrines = new ShrineSync(context, _session, () => _join.InSharedWorld);
        // Verren's caravan talk: the game's one-time cutscene, made again here where its trigger never ran or
        // its talk was refused - the camp looked over while Verren stands in it.
        _caravanComm = new CaravanCommCutscene(context, _session, () => _join.InSharedWorld);
        // Verren's cart and the carriage rides: the players within reach of the rider ride along in the dark, and
        // come out where it arrives.
        _cartTravel = new CartTravel(context, _session, () => _join.InSharedWorld);
        _cartRide = new CartRide(context, _session, () => _join.InSharedWorld);
        // The lute: each note played is heard from the player's character in the others' games.
        _lute = new LuteSync(context, _session, _players, () => _join.InSharedWorld);
        // Battle music while anyone here fights, not only when the game's own moments ask.
        _battleMusic = new BattleMusic(context, () => _join.InSharedWorld, () => _rounds.InCombat);
        // The world map's explored land: what one player uncovers, everyone has.
        _mapFog = new MapFogSync(context, _session, () => _join.InSharedWorld);
        // One stock per trader: a trade's end sends the trader's goods, gold and sold-out uniques to everyone.
        _merchants = new MerchantSync(context, _session, () => _join.InSharedWorld);
        // The caravan's backpacks: no one-off stock, but restocking goods of their followers' shops (UniqueRestock).
        new UniqueRestock(context);
        // An NPC's word of the world data (the hostage's following among them): what one game's dialogue says, all say.
        _npcData = new NpcDataSync(context, _session, () => _join.InSharedWorld);
        // A move's time shared out: 30 seconds over the day's length the host's word says - the players in the
        // world when it's automatic, or the multiplier set by hand (a round's turn keeps its 30).
        _turnTime = new TurnTime(context, _session, settings, () => _join.InSharedWorld, () => _rounds.Active, context.Log);
        // The long-lasting statuses (prayers, drugs, medicines, trainings, the sleep's vigor...) last as many turns
        // over their own as the day's length's rule says - the players now, when it's automatic - stretched or
        // shrunk again when it changes in play.
        _statusLength = new StatusLength(context, () => _turnTime.StatusLength);
        // A settlement's folk simulated by the share the host's "NPC simulation" rule allows: the ones nearest a
        // player kept at it, the rest stood down till they're near or the level rises - whoever runs the place
        // runs it by the rule (NpcSimulation).
        _npcSimulation = new NpcSimulation(context, _ownership, _session, () => _join.InSharedWorld,
            () => settings.NpcSimulation.Value);
        // Every place the game respawns comes back as the host's "POI update time" says - N days, -1 the
        // game's own tables (PoiUpdateTime).
        _poiUpdateTime = new PoiUpdateTime(context, () => settings.PoiUpdateTime.Value);
        // (A move in another place: only its time passes here, not a turn for our units.)
        _clock.PassTime = _turnTime.PassTurnTime;
        _dump = new DebugDump(context, _session, _areaUnits);
        // Our name to the others: the setting, or the Steam name.
        string PlayerName() => settings.Name.Value.Trim() is { Length: > 0 } name ? name : SteamName();
        // The main menu's Multiplayer screens (host, join - its dialog -, the game's Play buttons meanwhile, who's in).
        var join = context.UI.MainMenu.Add(new JoinDialog(_session, settings, context.Localization, PlayerName));
        // The host keeps everyone's save: a client joins the host's world, or makes a character for it.
        // Which of the world's player slots each player plays: the order they joined in, unless the host swaps them.
        _slots = new WorldSlots(_session);
        // Who plays which slot, and who that is - the host's, sent to everyone (the main menu's player list).
        // Host: a save picked on the main menu, gone into with Play - the slots chosen in between.
        var lobby = new HostLobby(context, _session);
        _roster = new SlotRoster(_session, _slots, lobby);
        _join = new JoinManager(context, _session, PlayerName, _slots);
        // One world for everyone in it: areas built alike, what's in them shared, the host's weather.
        _world = new WorldSync(context, _session, _join, _ownership);
        // A dungeon floor's rebuild traced - what each game builds its floors from, and says of as it does
        // (DungeonTrace; the world sync's own save-sendings are said of in WorldSync and SharedWorld).
        new DungeonTrace(context);
        // A room change the game refused (another still under way) leaves the next arrival's placement set:
        // watched, and put back before anything spends it.
        _transitGuard = new TransitGuard(context, _session, () => _join.InSharedWorld);
        // A cutscene must not outlive its room: a room's end stops one that's on (its controller is persistent -
        // it would carry cutscene_on into the next room and block every input for good, the cutscene's own
        // stopper gone with the room it played in), and a room change asked for under one is said in the log
        // (CutsceneGuard). And one must not outlive its talker either: the one whose dialogue was advancing
        // it, ending it, tells every game to release the cutscene it shows of it - a client replaying the
        // talker's shared story steps can be left with no stopper of its own, cutscene-bound for the room's
        // whole stay (CutsceneReleaseSync).
        new CutsceneGuard(context);
        new CutsceneReleaseSync(context, _session);
        // And a cutscene dialogue's end is the whole story's word: any dialogue ended in any game is told to
        // everyone by its root, and a game the word reaches for a cutscene dialogue whose end is known - the
        // road-side chapel's ambush - stops the cutscene on it, closes its own window of that dialogue, and
        // enters the battle the story ends in over its own bandits (DialogueEndSync).
        new DialogueEndSync(context, _session);
        // And the BlackTablet ritual's logic runs in the place's game alone - a follower's ritual
        // controller stays quiet, its tick and its wave alarm skipped while it follows - and the
        // priest going missing mid-ritual is traced: his own check's destruction, the quest's
        // kill_npcs, his leaving the owner's roster, and the owner finding none of him (BlackTabletRitualGuard).
        _blackTabletRitual = new BlackTabletRitualGuard(context, _session, _ownership, () => _join.InSharedWorld);
        // A multiplayer world's saves are named for who plays in it.
        new SaveNames(context, _session, PlayerName);
        // Before each save, what we know can go wrong put right. (Backing saves up, and asking about one after an error,
        // are StoneForge's.)
        new SaveCheck(context);
        // The fog of the room we're in written into the save data too (the game only writes it as a room ends, and
        // never calls that): a client rejoining keeps what it explored.
        new RoomFogSave(context);
        // Live ground loot where players are together: the place's owner's is the real one. Its packets' wire
        // half is built off the game's thread unless the local "Build loot packets off-thread" says otherwise.
        _loot = new LootSync(context, _session, _ownership, () => _join.InSharedWorld, _worker,
            () => settings.ItemWorker.Value);
        // A player's dropped things kept how long the host's "Player item retention" says, spared the game's
        // wipe of dropped loot where a place respawns it, each cleared as its own turns run out - the place's
        // owner's watch (ItemRetention).
        _itemRetention = new ItemRetention(context, _session, _ownership, () => _join.InSharedWorld,
            () => settings.ItemRetention.Value);
        // What a place is built with to be picked - herbs, mushrooms, sticks, berry bushes: picked once for everyone.
        _gather = new GatherSync(context, _session, _ownership, () => _join.InSharedWorld);
        // A client dying: back to its checkpoint (the host's last save), what it picked up since dropped where it fell.
        _death = new DeathSync(context, _session, _join, _ownership, _loot);
        // Doors opened or shut where players are together: the same in every game there.
        _doors = new DoorSync(context, _session, () => _join.InSharedWorld);
        // Wall torches lit, put out or taken where players are together: the same in every game there.
        _torches = new TorchSync(context, _session, () => _join.InSharedWorld);
        // Building entrances unlocked by one player: unlocked for everyone there, and saved so.
        _entrances = new EntranceLocks(context, _session, () => _join.InSharedWorld);
        _traps = new TrapSync(context, _session, () => _join.InSharedWorld);
        // The wilds' viper traps (o_snake_trap): the viper one lets out is the place owner's, and one spring is
        // everyone's - the trap taken out in every game there.
        _snakeTrap = new SnakeTrapSync(context, _session, _ownership, () => _join.InSharedWorld);
        // Traps players set - claw traps, caltrops: the place owner's, in everyone's game; they catch enemies only.
        _placedTraps = new PlacedTrapSync(context, _session, _ownership, _players, () => _join.InSharedWorld);
        _corpses = new CorpseSync(context, _session, _ownership, () => _join.InSharedWorld);
        _placeables = new PlaceableSync(context, _session, _ownership, () => _join.InSharedWorld);
        _groundEffects = new GroundEffectSync(context, _session, _ownership, () => _join.InSharedWorld);
        // Thrown bombs where players are together: their burst seen and heard by all, a jar's swarm the owner's.
        _bombs = new BombSync(context, _session, _ownership, () => _join.InSharedWorld);
        // Chests, barrels and tombs where players are together: one set of contents - one player in each at a
        // time, as the host's "Enable Container Mutex Lock" has it (a client's own toggle is nobody's word).
        _chests = new ChestSync(context, _session, _ownership, () => _join.InSharedWorld,
            () => settings.ContainerMutex.Value);
        // The chest by the bed: each player's own stash in it, kept in the host's world.
        // Crates, barrels and furniture where players are together: one health pool each, broken for everyone.
        _breakables = new BreakableSync(context, _session, _ownership, () => _join.InSharedWorld);
        // Ore veins where players are together: the place owner's roster, and mining damage shared - the ore a
        // follower mines out is its drop (LootSync).
        _ores = new OreSync(context, _session, _ownership, () => _join.InSharedWorld);
        _stash = new PersonalStash(context, _session, () => _join.WorldSlot, _slots, () => _join.InSharedWorld);
        // One set of markers on the world map for everyone in the world.
        _markers = new MapMarkerSync(context, _session, () => _join.InSharedWorld);
        // The other players on it too: the world cell in their ordinary state stream, a native mark and their name.
        _mapPlayers = new WorldMapPlayers(context, _session, settings, context.Localization, () => _join.InSharedWorld);
        // One story: quest steps, reputation, dialogue and location flags, crime records; quest items held by anyone.
        _quests = new QuestSync(context, _session, _join);
        // One set of contracts: the host's, kept alike, with deadlines on the host's clock.
        _contracts = new ContractSync(context, _session, _join, _quests);
        // One set of settlement situations - a fair, a pilgrimage, the economy: the host's.
        _situations = new SituationSync(context, _session, _join);
        _menu = new MultiplayerMenu(context, _session, settings, PlayerName, join, () => _join.Status, _slots, _roster, lobby);
        // Our version line on the main menu's bottom-right, mirroring the one StoneForge injects at the
        // bottom-left (VersionStamp).
        new VersionStamp(context, context.Localization);
        // Dev tools for the mod's contributors (mod.json): Ctrl+Shift+M.
        _dev = new DevTools(context, new DevHooks
        {
            Session = _session,
            Ownership = _ownership,
            AreaUnits = _areaUnits,
            Players = _players,
            InSharedWorld = () => _join.InSharedWorld,
            Dump = _dump.Write,
            InventoryDump = _dump.WriteInventory,
            Features = new (string, Func<string>)[]
            {
                ("units", () => _areaUnits.DevSummary),
                ("ambushes", () => _ambush.DevSummary),
                ("cutscene triggers", () => _cutsceneTriggers.DevSummary),
                ("caravan comm", () => _caravanComm.DevSummary),
                ("viper traps", () => _snakeTrap.DevSummary),
                ("placeables", () => _placeables.DevSummary),
                ("ground effects", () => _groundEffects.DevSummary),
                ("bombs", () => _bombs.DevSummary),
                ("situations", () => _situations.DevSummary),
                ("chests", () => _chests.DevSummary),
                ("ores", () => _ores.DevSummary),
                ("items kept", () => _itemRetention.DevSummary),
                ("steam", () => _session.SteamSummary),
                ("item worker", () => _worker.Summary),
                ("talk", () => _talk.DevSummary),
                ("rounds", () => _rounds.Active ? "a round is on" : "no round"),
                ("npc simulation", () => _npcSimulation.DevSummary),
            },
            // (What each keeps for the place we're in: dropped, so each starts over and asks the owner again.)
            Resync = () =>
            {
                _areaUnits.Clear();
                _loot.Clear();
                _itemRetention.Rescan();
                _gather.Clear();
                _corpses.Clear();
                _placeables.Clear();
                _groundEffects.Clear();
                _chests.Clear();
                _breakables.Clear();
                _ores.Clear();
                _traps.Clear();
                _placedTraps.Clear();
                _doors.Clear();
                _torches.Clear();
                _entrances.Clear();
            },
            SyncStash = () => _chests.SyncStash(),
            RepairFees = () => _quests.RepairFees(),
            ForceCleanDrops = () => _itemRetention.ForceClean(),
        });
        context.Log($"StoneshardMP {context.Manifest.Version} (protocol {Session.Protocol}), LiteNetLib networking");
    }

    // Switched off (or reloaded): out of any session, the port freed.
    public void Unload()
    {
        _session.Stop("");
        _worker.Stop();
        _players.Clear();
        _party.Clear();
        _effects.Clear();
        _ownership.Clear();
        _areaUnits.Clear();
        _sense.Clear();
        _combat.Clear();
        _rounds.Clear();
        _turnTime.Clear();
        _doors.Clear();
        _torches.Clear();
        _entrances.Clear();
        _traps.Clear();
        _snakeTrap.Clear();
        _cutsceneTriggers.Clear();
        _caravanComm.Clear();
        _placedTraps.Clear();
        _corpses.Clear();
        _placeables.Clear();
        _groundEffects.Clear();
        _bombs.Clear();
        _talk.Clear();
        _death.Clear();
        _sleep.Clear();
        _psyche.Clear();
        _recipes.Clear();
        _mapFog.Clear();
        _summons.Clear();
        _sounds.Clear();
        _caravan.Clear();
        _shrines.Clear();
        _cartTravel.Clear();
        _cartRide.Clear();
        _merchants.Clear();
        _npcData.Clear();
        _chests.Clear();
        _breakables.Clear();
        _ores.Clear();
        _stash.Clear();
        _slots.Clear();
        _roster.Clear();
        _markers.Clear();
        _mapPlayers.Clear();
        _follow.Clear();
        _clock.Clear();
        _join.Clear();
        _world.Clear();
        _transitGuard.Clear();
        _loot.Clear();
        _itemRetention.Clear();
        _gather.Clear();
        _quests.Clear();
        _blackTabletRitual.Clear();
        _contracts.Clear();
        _situations.Clear();
        _frameLog.Clear();
        _npcSimulation.Clear();
    }

    public void Tick(double deltaTime)
    {
        // (Where our player is, worked out again this frame when asked.)
        OurPlayer.NewFrame();
        // (Each part timed for StoneForge's profiler, Ctrl+Shift+P. The network's time includes what the packets it hands
        // out do - an area's units applied, loot made...)
        Profiler.Measure(_context, "network", _session.Poll);
        // (The item worker's finished builds - a loot packet's wire body, built off the game's thread -
        // applied and sent; the game's thread's half of Net\Worker.)
        Profiler.Measure(_context, "item worker", () => _worker.Drain(_loot.ApplyLoot));
        // (The host's rules out to the session as they change, and the automatic lengths' players into the
        // settings themselves.)
        _serverRules.Tick();
        if (Game.Running)
        {
            Profiler.Measure(_context, "menu", _menu.Tick);
            Profiler.Measure(_context, "slots", _roster.Tick);
            Profiler.Measure(_context, "join", _join.Tick);
            Profiler.Measure(_context, "world", _world.Tick);
            Profiler.Measure(_context, "transit guard", _transitGuard.Tick);
            // (Who runs our place, before anything that goes by it.)
            Profiler.Measure(_context, "ownership", _ownership.Tick);
            Profiler.Measure(_context, "loot", _loot.Tick);
            Profiler.Measure(_context, "item retention", _itemRetention.Tick);
            Profiler.Measure(_context, "gather", _gather.Tick);
            Profiler.Measure(_context, "doors", _doors.Tick);
            Profiler.Measure(_context, "torches", _torches.Tick);
            Profiler.Measure(_context, "entrances", _entrances.Tick);
            Profiler.Measure(_context, "traps", _traps.Tick);
            Profiler.Measure(_context, "viper traps", _snakeTrap.Tick);
            Profiler.Measure(_context, "cutscene triggers", _cutsceneTriggers.Tick);
            Profiler.Measure(_context, "caravan comm", _caravanComm.Tick);
            Profiler.Measure(_context, "placed traps", _placedTraps.Tick);
            Profiler.Measure(_context, "corpses", _corpses.Tick);
            Profiler.Measure(_context, "placeables", _placeables.Tick);
            Profiler.Measure(_context, "ground effects", _groundEffects.Tick);
            Profiler.Measure(_context, "talk", _talk.Tick);
            Profiler.Measure(_context, "death", _death.Tick);
            Profiler.Measure(_context, "sleep", _sleep.Tick);
            Profiler.Measure(_context, "psyche", _psyche.Tick);
            Profiler.Measure(_context, "recipes", _recipes.Tick);
            Profiler.Measure(_context, "summons", _summons.Tick);
            Profiler.Measure(_context, "caravan", _caravan.Tick);
            Profiler.Measure(_context, "shrines", _shrines.Tick);
            Profiler.Measure(_context, "cart travel", _cartTravel.Tick);
            Profiler.Measure(_context, "cart ride", _cartRide.Tick);
            Profiler.Measure(_context, "lute", _lute.Tick);
            Profiler.Measure(_context, "sounds", _sounds.Tick);
            Profiler.Measure(_context, "battle music", _battleMusic.Tick);
            Profiler.Measure(_context, "map fog", _mapFog.Tick);
            Profiler.Measure(_context, "chests", _chests.Tick);
            Profiler.Measure(_context, "breakables", _breakables.Tick);
            Profiler.Measure(_context, "ores", _ores.Tick);
            Profiler.Measure(_context, "stash", _stash.Tick);
            Profiler.Measure(_context, "map markers", _markers.Tick);
            Profiler.Measure(_context, "world-map players", _mapPlayers.Tick);
            Profiler.Measure(_context, "quests", _quests.Tick);
            Profiler.Measure(_context, "black tablet ritual", _blackTabletRitual.Tick);
            Profiler.Measure(_context, "contracts", _contracts.Tick);
            Profiler.Measure(_context, "situations", _situations.Tick);
            Profiler.Measure(_context, "frame log", _frameLog.Tick);
            Profiler.Measure(_context, "players", _players.Tick);
            Profiler.Measure(_context, "party", _party.Tick);
            Profiler.Measure(_context, "ui plus clock", _uiPlusClock.Tick);
            Profiler.Measure(_context, "effects", _effects.Tick);
            Profiler.Measure(_context, "area units", _areaUnits.Tick);
            Profiler.Measure(_context, "npc simulation", _npcSimulation.Tick);
            Profiler.Measure(_context, "senses", _sense.Tick);
            Profiler.Measure(_context, "grid repair", _gridRepair.Tick);
            Profiler.Measure(_context, "rounds", _rounds.Tick);
            Profiler.Measure(_context, "clock", _clock.Tick);
            Profiler.Measure(_context, "status length", _statusLength.Tick);
            Profiler.Measure(_context, "dump", _dump.Tick);
            Profiler.Measure(_context, "dev tools", _dev.Tick);
        }
    }

    // The player's Steam name ("Player" without Steam).
    private static string SteamName()
    {
        string name = Steam.PersonaName;
        return name.Length > 0 ? name : "Player";
    }
}
