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
using StoneshardMP.Features.Quests;
using StoneshardMP.Features.Saves;
using StoneshardMP.Features.Sounds;
using StoneshardMP.Features.Vision;
using StoneshardMP.Features.World;
using StoneshardMP.Net;

namespace StoneshardMP;

// StoneshardMP on StoneForge: co-op over LiteNetLib. A trusted mod (mod.json "trusted": true) - it needs the
// network, and brings LiteNetLib (lib\). Being ported feature by feature from the GML version (MSL), milestone by
// milestone; so far: the session - hosting, joining, players coming and going (Net\Session) - and the other
// players on our screen (Features\Players\PlayerManager) - each feature in its own folder under Features.
public sealed class MultiplayerMod : IStoneMod, ITickable
{
    private ModContext _context = null!;
    private Session _session = null!;
    private PlayerManager _players = null!;
    private PartyFrames _party = null!;
    private EffectManager _effects = null!;
    private AreaOwnership _ownership = null!;
    private AreaUnits _areaUnits = null!;
    private SenseSync _sense = null!;
    private GridRepair _gridRepair = null!;
    private CombatFeature _combat = null!;
    private CrimeSync _crimes = null!;
    private TalkSync _talk = null!;
    private DevTools _dev = null!;
    private DeathSync _death = null!;
    private SleepSync _sleep = null!;
    private RecipeSync _recipes = null!;
    private SummonSync _summons = null!;
    private CaravanSync _caravan = null!;
    private LuteSync _lute = null!;
    private SoundSync _sounds = null!;
    private BattleMusic _battleMusic = null!;
    private MapFogSync _mapFog = null!;
    private MerchantSync _merchants = null!;
    private TurnRounds _rounds = null!;
    private TurnTime _turnTime = null!;
    private DoorSync _doors = null!;
    private EntranceLocks _entrances = null!;
    private TrapSync _traps = null!;
    private PlacedTrapSync _placedTraps = null!;
    private CorpseSync _corpses = null!;
    private PlaceableSync _placeables = null!;
    private GroundEffectSync _groundEffects = null!;
    private BombSync _bombs = null!;
    private ChestSync _chests = null!;
    private BreakableSync _breakables = null!;
    private PersonalStash _stash = null!;
    private WorldSlots _slots = null!;
    private SlotRoster _roster = null!;
    private MapMarkerSync _markers = null!;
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
    private ContractSync _contracts = null!;
    private SituationSync _situations = null!;
    private FrameLogSync _frameLog = null!;
    private ServerSettings _serverRules = null!;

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
        // The session's rules as the host's settings have them: "Allow teamkill", "Player intercept
        // projectiles" and "Enable Container Mutex Lock" are the server's to set, and every game runs them as
        // the host has them - the host's word put into the settings themselves as it's heard (ServerSettings).
        _serverRules = new ServerSettings(_session, settings.AllowTeamkill,
            settings.PlayerInterceptProjectiles, settings.ContainerMutex, context.Log);
        _players = new PlayerManager(context, _session,
            () => settings.ShowNames.Value,
            () => _join.InSharedWorld,
            () => _serverRules.AllowTeamkill,
            // (Both colours are 0xRRGGBB as typed; the game's drawing reads its colours the other way about -
            // red in the low byte. ColorSetting.GameColour turns one into the other at the one place they're wired.)
            () => ColorSetting.GameColour(settings.AttackPlayerColor.Value),
            () => (NameplateMode)settings.NameplateEnabled.Value,
            () => settings.NameplateSize.Value,
            () => ColorSetting.GameColour(settings.NameplateColor.Value),
            () => settings.NameplateAlpha.Value,
            () => settings.NameplateOffsetX.Value,
            () => settings.NameplateOffsetY.Value);
        // A frame for each of the others: health, energy, level, effects, which way they are.
        _party = new PartyFrames(context, _session, settings, () => _join.InSharedWorld);
        // "Follow" on another player's right-click menu: walk after them.
        _follow = new Follow(context, _session, _players);
        // "Swap" on it: trade places with them, as the game's own swap with a character in the way does.
        new SwapSync(context, _session, _players, () => _join.InSharedWorld);
        _effects = new EffectManager(context, _session);
        // Who runs each place players share: whoever got there first; the others follow (units, loot, fights, rounds).
        _ownership = new AreaOwnership(context, _session, () => _join.InSharedWorld);
        _areaUnits = new AreaUnits(context, _session, _ownership, () => _players.ObjectIndex);
        // What each player senses here - the units they see or hear, told to the others: a unit no one here can see
        // or hear but someone else does gets the game's own "?" over it, and another player out of our vision always
        // has one (Vision\SenseSync).
        _sense = new SenseSync(_session, _ownership, _areaUnits, _players, () => _join.InSharedWorld);
        _gridRepair = new GridRepair(context, _players);
        // (Running a place, our units step off a cell another player's on.)
        _players.OwnsArea = () => _ownership.Role == AreaRole.Owner;
        // (Nobody pushed across a cell while a round's turns are where everyone stands.)
        _players.RoundActive = () => _rounds.Active;
        // The action log: each frame's lines go to the others in the same place.
        _frameLog = new FrameLogSync(context, _session, () => _join.InSharedWorld, () => settings.ShowOtherPlayersLogs.Value);
        // Our sounds - a shout, a shot, a drawn bow - heard from our character in the others' games; and, replaying
        // the owner's unit's attack on us, the attack's sounds sent back to the owner's game (CombatSync).
        _sounds = new SoundSync(context, _session, _players, () => _join.InSharedWorld);
        // Combat where players are together: fights, noise, Determination's strikes. The "Allow teamkill" setting
        // governs whether one player's attack or spell may harm another (CombatSync sends it to their game).
        _combat = new CombatFeature(context, _session, _areaUnits, _ownership, _players, _frameLog, _sounds,
            () => _join.InSharedWorld, () => _serverRules.AllowTeamkill);
        // (Running a place, a unit a follower's Planar Exchange just swapped stays put - their stand-in's stale state
        // would push it aside.)
        _players.JustSwapped = unit => _combat.JustSwapped(unit);
        _crimes = new CrimeSync(context, _session, _areaUnits, _ownership, () => _join.InSharedWorld);
        _talk = new TalkSync(context, _session, _areaUnits, _ownership, _players, () => _join.InSharedWorld);
        // One completed action is one world turn for everyone: a client's moves turn the host's world, the host's own
        // turn the clients' clocks (a place's owner moving its units, streamed to its followers by AreaUnits).
        // Shared turn-based rounds where players are together and anyone needs turns (in combat, bleeding out, on fire),
        // with their turn order shown on the HUD.
        _rounds = new TurnRounds(context, _session, _ownership, () => _join.InSharedWorld, slot => _players.UnitOf(slot));
        // Looking at a unit or another player is not an action: Explore still opens while another player has the turn.
        new InspectInRound(context, _rounds, _players);
        // The cursor over another player's stand-in: the game's attack cursor only where an attack may land, and in
        // the attack-player colour then (PlayerManager.MayAttackPlayers is the gate the attack itself sits behind).
        new PlayerCursor(context, _players);
        // A move's time shared out: 30 seconds over the number of players in the world (a round's turn keeps its 30).
        // Only the host sleeps; everyone fades out with it, and wakes at its clock.
