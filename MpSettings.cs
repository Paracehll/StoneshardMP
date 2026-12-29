using System.Collections.Generic;
using System.Globalization;
using StoneForge;
using StoneshardMP.Features.Menu;
using StoneshardMP.Features.Players;
using StoneshardMP.Net;

namespace StoneshardMP;

// The mod's settings (on its page in the Mods window, and on the game's Settings menu MP tab: Menu\MpTab): who we
// are, and the host's port and player limit. Where to join is asked by the Join Game dialog, which keeps the last
// address typed (JoinAddress: not on the page).
// Labels and tooltips come from this folder's Localization\<language>.json (StoneForge's ModLocalization), which
// has a key for each - ModSetting's texts are read-only after registration, so this is the one moment they're set.
public sealed class MpSettings
{
    public TextSetting Name { get; }
    public TextSetting JoinAddress { get; }
    public NumberSetting Port { get; }
    public SliderSetting MaxPlayers { get; }
    public ToggleSetting ShowNames { get; }
    public ToggleSetting PartyFrames { get; }

    // The day's clock over the party frames: the game's 24 hours as the turn multiplier has them, its tooltip
    // the day's progress in turns. A look of our own - what one screen shows is not the session's to set.
    public ToggleSetting ShowClock { get; }
    // UI Plus's own clock - the one it puts on the bottom panel - hidden while this is on, so ours (the
    // party frames' clock) or nothing stands in its place. A local look like the clock's: what one screen
    // shows is not the session's to set, and UI Plus's own "Clock" setting is left as it is.
    public ToggleSetting HideUiPlusClock { get; }
    // (The party frames slid away - their tab; not on the settings page.)
    public ToggleSetting PartyHidden { get; }
    // Where the frames sit (the game's own place is the screen's right edge, from the top).
    public SliderSetting PartyOffsetX { get; }
    public SliderSetting PartyOffsetY { get; }
    public SliderSetting PartyScale { get; }
    // The turn order (under the status effects, screen centre): where it sits, how big, and which way it runs.
    public SliderSetting TurnOffsetX { get; }
    public SliderSetting TurnOffsetY { get; }
    public SliderSetting TurnScale { get; }
    public ChoiceSetting TurnDirection { get; }

    // Nameplate settings (NameplateEnabled is a choice: off, on hover, always show - NameplateMode)
    public ChoiceSetting NameplateEnabled { get; }
    public SliderSetting NameplateSize { get; }
    public SliderSetting NameplateOffsetX { get; }
    public SliderSetting NameplateOffsetY { get; }
    public ColorSetting NameplateColor { get; }
    public SliderSetting NameplateAlpha { get; }

    // The colour the world map's player markers wear (the mod's own marks and the game's own player mark alike,
    // tinted over their vanilla draw): white by default - the game's own look.
    public ColorSetting MapPlayerMarkerColor { get; }

    // Logging settings
    public ToggleSetting ShowOtherPlayersLogs { get; }

    // Teamkill, one rule in three levels (the choice's options, in the order ServerSettings reads them): 0 none -
    // nobody's harmed, and a shot in flight passes a player standing on its line of fire by (TargetingSync filters
    // us from the scan that picks such targets); 1 players block projectiles - still nobody's harmed by a swing, a
    // spell or a throw, but a shot in flight (an arrow, a thrown stone, a bolt, a fireball...) may take a player on
    // its line as its target, as it does any unit; 2 enable teamkill - another player is a target like any enemy:
    // what one of us does to them (a swing, a shot, a spell, a throw) is resolved against their stand-in here and
    // sent to their game (CombatSync), and their doing to us is taken when it arrives - with the shots of level 1
    // taken too. The levels take one another in: 2 implies 1 implies 0's harmlessness. None is the default. The
    // movement spells that trade places (Wormhole, Planar Exchange) take a player at every level, and auto-targeting
    // never locks onto one.
    public ChoiceSetting AllowTeamkill { get; }

    // The teamkill rule's levels as the game reads them: whether players may harm players (the top level), and
    // whether a shot in flight may take a player on its line of fire as its target (the middle level and up - the
    // top takes the players in the way of shots with it).
    public bool TeamkillOn => AllowTeamkill.Value == 2;
    public bool PlayerInterceptProjectiles => AllowTeamkill.Value >= 1;

    // The colour attacking a player wears: the attack highlight on a stand-in under the cursor and the attack
    // cursor over them, while the teamkill rule's top level makes them attackable (PlayerManager draws it, PlayerCursor tints
    // it). A local, visual setting - what the game's own attack red is on our screen is ours to choose: picked on
    // a slider and previewed beside it (ColorSetting), the game's own attack red by default.
    public ColorSetting AttackPlayerColor { get; }

    // The colour merely hovering a player wears: the same highlight on a stand-in under the cursor while
    // the teamkill rule keeps them unharmed - whoever the player is. A local, visual setting, as the attack
    // colour above is: white by default.
    public ColorSetting HoverPlayerColor { get; }

    // What the inspection card (Explore) shows of another player's skills (PlayerSkillShow, in their order):
    // nothing; their active skills with cooldowns; or all their skills, actives and passives - the skills everyone
    // has (Craft, campfire, butchering, trap search...) left out either way. A local look, like the nameplates':
    // it changes only our screen (what we send is always all of ours). All is the default - the card's showing
    // skills at all is the newer half of it. (ChoiceSetting saves by the option's text, so a language change
    // gives way to the default again.)
    public ChoiceSetting ShowPlayerSkills { get; }

    // The training Leif's Personal Training gives in a shared world (LeifTraining): whoever pays him for it
    // trains the whole party, and the training each player takes - the payer's own included - is that player's
    // own setting's, not the type the dialogue's choice named: strength, endurance, agility or precision
    // (coordination), as the game's four trainings are. Agility, the game's own default. A local setting: each
    // player's training is their own's to choose. (ChoiceSetting saves by the option's text, so a language
    // change gives way to the default again.)
    public ChoiceSetting LeifTraining { get; }

    // Whether the party frames show other players' status effect icons (PartyFrame draws them from their Party
    // packets): a local look like the nameplates' - turning it off hides the icons here only; their effects are
    // still sent and received (and still say who's out cold), just not drawn on the frames.
    public ToggleSetting ShowPlayerStatusEffects { get; }

    // Whether the party frames show, under a player's status effect icons, the skills of theirs still on
    // cooldown (PartyFrame draws the icons the inspection card makes for them; only cooling ones show).
    // A local look like the other two: off, and no icon instances are made for the frames at all.
    public ToggleSetting ShowPlayerSkillCooldowns { get; }

    // Whether the ground loot's owner packets (LootSync: its snapshots of, and changes to, the loot sent to
    // the followers) have their wire body - JSON document, gzip, packet layout - built on a worker thread
    // off the game's (Net\Worker's ItemWorker), the game's thread only capturing the loot's state and
    // sending what comes back. Off: built right on the game's thread, as it always was. A local performance
    // option - what one screen spends its own CPU on is its own's to choose, and the packets sent are the
    // same either way. On by default.
    public ToggleSetting ItemWorker { get; }

    // The container mutex lock: when on (the host's word - ServerSettings), only one player at a time has a
    // container open; the others' game closes their window again the moment it opens, before anything of their
    // opening is noted or said. Off (the default), containers are many-at-once, kept equal cell by cell (ChestSync).
    public ToggleSetting ContainerMutex { get; }

    // How many turns a player's dropped things (and the gear a death drops) last on the ground before the world
    // clears each one, marked per item as it drops (ItemRetention); -1, the default, never clears them - and
    // either way they're spared the game's wipe of dropped loot where a place respawns it. Changed in play, the
    // new length is put on the things already lying there too, counted from each one's drop. The host's word
    // (ServerSettings): one rule for the session, wherever the drops are made.
    public NumberSetting ItemRetention { get; }

    // Whether a status effect that burns turns (a bleed, a burn, a poison...) holds play in the turn phase while
    // anyone here has one (TurnReasons.Dots): another player's moves then can't hurry the world through its turns
    // and skip the effect's ticks. On by default - the fix for a bleed ticking away whole turns while the party
    // hurried somewhere - and the host's word (ServerSettings): the session's phases are everyone's.
    public ToggleSetting DotForcesTurns { get; }

    // How long (in seconds) a player in a shared round may go without acting before the round's owner skips
    // them (TurnRounds), so nobody holds a round up for good; 30, the default it always was. -1 never skips
    // anyone - the round waits however long the player takes. The host's word (ServerSettings).
    public NumberSetting TurnTimeout { get; }

    // How much of what players sense is shared (SenseSync), the host's word (ServerSettings): none; or partial - the
    // game's own "?" over an enemy only another player sees or hears. (ChoiceSetting saves by the option's text, so a
    // language change gives way to the default again. The options' order is the level's meaning: 0 none, 1 partial.)
    public ChoiceSetting SharedIntel { get; }

    // Whether a bed only takes the host's sleep - the mod's older way (SleepSync): a client's is refused with a
    // word, and they sleep when the host does, the sleep's vigor only for whoever stood beside its bed. Off (the
    // default), anyone may sleep, and everyone sleeps with the sleeper. The host's word (ServerSettings).
    public ToggleSetting HostOnlySleep { get; }

    // How much of a settlement's folk is simulated at once ("NPC simulation", NpcSimulation): 1.0, the default, is
    // all of them - the game's own way; lower, only that share acts together, the ones nearest a player first, the
    // rest stood down till they're near or the level rises. The host's word (ServerSettings): whoever runs a place
    // runs its folk as it says.
    public SliderSetting NpcSimulation { get; }

    // How long places take to respawn ("POI update time", PoiUpdateTime), in days: -1, the default, leaves
    // each as the game's own tables have it - a settlement 3 hours, a point of interest 4 to 28 by how wild
    // it stands, growth 10 to 20 days; N makes every place the game respawns take N days, 0 respawning it
    // the moment it's entered again. The host's word (ServerSettings): one pace for the session's world.
    public NumberSetting PoiUpdateTime { get; }

    // How many turns a day takes, over the game's own 2880 (TurnTime divides each world turn's 30 seconds by it):
    // at 2, a day is 5760 moves long and its hours pass twice as slowly move by move. The host's word: the sun
    // sets for everyone at the same move.
    public SliderSetting DayLength { get; }

    // How many turns the long-lasting statuses take, over their own (StatusLength stretches the food, prayers,
    // drugs, medicines, trainings, the sleep's vigor and their kin where they're made): so a meal outlasts a
    // longer day by the same share as it always did. The host's word.
    public SliderSetting StatusLength { get; }

    // How the two lengths are set (ServerSettings): automatic - each of them is the count of players in the
    // world now, so a bigger party gets a longer day and its meals keep pace - or manual, the sliders above as
    // the host set them. The host's word. (ChoiceSetting saves by the option's text, so a language change gives
    // way to the default again.)
    public ChoiceSetting TurnMultiplier { get; }

    /// <summary>Whether the two lengths are automatic's to write (their sliders stand down on the page meanwhile).</summary>
    public bool IsAutomatic => TurnMultiplier.Value == Automatic;

    // Our own values of the host's rules while a session's are in their settings ("" when none are): what's in the
    // settings is saved as it's set, so a game closed mid-session kept the session's (ServerSettings puts these back).
    public TextSetting OwnRules { get; }

    // The "Turn multiplier" choice's automatic option - its first (the options' order is the mode's meaning:
    // 0 automatic, 1 manual). The two lengths follow the players in the world while it's the mode's word.
    private const int Automatic = 0;

    // The settings that are the host's word, registered as they're made in the constructor: ServerSettings reads
    // this list and carries each rule to the session (the packet's keys their own), knowing none of them by name.
    public List<ServerRule> ServerRules { get; } = new();

    // Every setting indexed by the key it was registered with under ModSettings, so the menu's page (MpTab) can
    // read and write values generically by key instead of hardcoding each key in a switch statement.
    private readonly Dictionary<string, object> _byKey = new();

    // The settings that are the server's (the host's) to set - marked as they're declared, by Server.
    private readonly HashSet<ModSetting> _server = new();

    public MpSettings(ModSettings settings, ModLocalization texts)
    {
        Name = settings.Text("name", texts.Get("name"), "", maxLength: 32, tooltip: texts.Get("name.tooltip"));
        JoinAddress = settings.Text("joinAddress", texts.Get("joinAddress"), "127.0.0.1", maxLength: 64, tooltip: texts.Get("joinAddress.tooltip"));
        JoinAddress.Visible = false;
        // (Typed - digits only - and a port: 1 to 65535, what a UDP port can be.)
        Port = Server(settings.Number("port", texts.Get("port"), 7777, min: 1, max: ushort.MaxValue, tooltip: texts.Get("port.tooltip")));
        MaxPlayers = Server(settings.Slider("maxPlayers", texts.Get("maxPlayers"), 4, min: 2, max: Net.Session.MaxPlayers, step: 1, tooltip: texts.Get("maxPlayers.tooltip")));
        MaxPlayers.Format = value => $"{value:0}";
        ShowNames = settings.Toggle("showNames", texts.Get("showNames"), true, texts.Get("showNames.tooltip"));
        PartyFrames = settings.Toggle("partyFrames", texts.Get("partyFrames"), true, texts.Get("partyFrames.tooltip"));
        ShowClock = settings.Toggle("showClock", texts.Get("showClock"), true, texts.Get("showClock.tooltip"));
        HideUiPlusClock = settings.Toggle("hideUiPlusClock", texts.Get("hideUiPlusClock"), false, texts.Get("hideUiPlusClock.tooltip"));
        PartyHidden = settings.Toggle("partyHidden", texts.Get("partyHidden"), false);
        PartyHidden.Visible = false;
        PartyOffsetX = settings.Slider("partyOffsetX", texts.Get("partyOffsetX"), 0, min: -900, max: 0, step: 1, tooltip: texts.Get("partyOffsetX.tooltip"));
        PartyOffsetY = settings.Slider("partyOffsetY", texts.Get("partyOffsetY"), 0, min: -250, max: 500, step: 1, tooltip: texts.Get("partyOffsetY.tooltip"));
        PartyOffsetX.Format = value => value.ToString("+0;-0;0", CultureInfo.InvariantCulture);
        PartyOffsetY.Format = value => value.ToString("+0;-0;0", CultureInfo.InvariantCulture);
        PartyScale = settings.Slider("partyScale", texts.Get("partyScale"), 1.0, min: 0.1, max: 2.0, step: 0.1, tooltip: texts.Get("partyScale.tooltip"));
        PartyScale.Format = value => $"{value:0.0}x";
        TurnOffsetX = settings.Slider("turnUiOffsetX", texts.Get("turnUiOffsetX"), 0, min: -600, max: 600, step: 2, tooltip: texts.Get("turnUiOffsetX.tooltip"));
        TurnOffsetY = settings.Slider("turnUiOffsetY", texts.Get("turnUiOffsetY"), 0, min: -200, max: 600, step: 2, tooltip: texts.Get("turnUiOffsetY.tooltip"));
        TurnOffsetX.Format = value => value.ToString("+0;-0;0", CultureInfo.InvariantCulture);
        TurnOffsetY.Format = value => value.ToString("+0;-0;0", CultureInfo.InvariantCulture);
        TurnScale = settings.Slider("turnUiScale", texts.Get("turnUiScale"), 1.0, min: 0.5, max: 2.0, step: 0.1, tooltip: texts.Get("turnUiScale.tooltip"));
        TurnScale.Format = value => $"{value:0.0}x";
        // (ChoiceSetting saves by the option's text, so a language change gives way to the default again.)
        TurnDirection = settings.Choice("turnDirection", texts.Get("turnDirection"),
            new[] { texts.Get("turnLayout.horizontal"), texts.Get("turnLayout.vertical") },
            defaultIndex: 0, texts.Get("turnDirection.tooltip"));

        // Nameplate settings group. The choice's options are this folder's localization texts, as its other
        // settings' labels are (the Mods window shows them as declared), in NameplateMode's order: 2 (Always)
        // is the old toggle's default - on. (ChoiceSetting saves by the option's text, so a language change
        // gives way to the default again.)
        NameplateEnabled = settings.Choice("nameplateEnabled", texts.Get("nameplateEnabled"),
            new[] { texts.Get("nameplateMode.off"), texts.Get("nameplateMode.hover"), texts.Get("nameplateMode.always") },
            defaultIndex: 2, texts.Get("nameplateEnabled.tooltip"));
        NameplateSize = settings.Slider("nameplateSize", texts.Get("nameplateSize"), 1.0, min: 0.1, max: 2.0, step: 0.1, tooltip: texts.Get("nameplateSize.tooltip"));
        NameplateSize.Format = value => $"{value:0.0}x";
        NameplateOffsetX = settings.Slider("nameplateOffsetX", texts.Get("nameplateOffsetX"), 0, min: -50, max: 50, step: 1, tooltip: texts.Get("nameplateOffsetX.tooltip"));
        NameplateOffsetY = settings.Slider("nameplateOffsetY", texts.Get("nameplateOffsetY"), 0, min: -50, max: 50, step: 1, tooltip: texts.Get("nameplateOffsetY.tooltip"));
        NameplateOffsetX.Format = value => value.ToString("+0;-0;0", CultureInfo.InvariantCulture);
        NameplateOffsetY.Format = value => value.ToString("+0;-0;0", CultureInfo.InvariantCulture);
        NameplateColor = new ColorSetting(settings.Number("nameplateColor", texts.Get("nameplateColor"), 0xFFFF00, min: 0, max: 0xFFFFFF, tooltip: texts.Get("nameplateColor.tooltip")));
        NameplateAlpha = settings.Slider("nameplateAlpha", texts.Get("nameplateAlpha"), 1.0, min: 0.0, max: 1.0, step: 0.1, tooltip: texts.Get("nameplateAlpha.tooltip"));
        NameplateAlpha.Format = value => $"{value:0%}";
        MapPlayerMarkerColor = new ColorSetting(settings.Number("mapPlayerMarkerColor", texts.Get("mapPlayerMarkerColor"),
            0xFFFFFF, min: 0, max: 0xFFFFFF, tooltip: texts.Get("mapPlayerMarkerColor.tooltip")));

        // Logging settings
        ShowOtherPlayersLogs = settings.Toggle("showOtherPlayersLogs", texts.Get("showOtherPlayersLogs"), false, texts.Get("showOtherPlayersLogs.tooltip"));
        // (The options' order is the rule's meaning: 0 none, 1 players block projectiles, 2 enable teamkill -
        // ServerSettings reads the index.)
        AllowTeamkill = Server(settings.Choice("teamkill", texts.Get("teamkill"),
            new[] { texts.Get("teamkill.none"), texts.Get("teamkill.block"), texts.Get("teamkill.on") },
            defaultIndex: 0, texts.Get("teamkill.tooltip")));
        AttackPlayerColor = new ColorSetting(settings.Number("attackPlayerColor", texts.Get("attackPlayerColor"), 0xC20202, min: 0, max: 0xFFFFFF, tooltip: texts.Get("attackPlayerColor.tooltip")));
        HoverPlayerColor = new ColorSetting(settings.Number("hoverPlayerColor", texts.Get("hoverPlayerColor"), 0xFFFFFF, min: 0, max: 0xFFFFFF, tooltip: texts.Get("hoverPlayerColor.tooltip")));
        ShowPlayerSkills = settings.Choice("showPlayerSkills", texts.Get("showPlayerSkills"),
            new[] { texts.Get("showPlayerSkills.none"), texts.Get("showPlayerSkills.actives"), texts.Get("showPlayerSkills.all") },
            defaultIndex: 2, texts.Get("showPlayerSkills.tooltip"));
        // (The options' order is LeifTraining's Types - the index names the training's buff.)
        LeifTraining = settings.Choice("leifTraining", texts.Get("leifTraining"),
            new[] { texts.Get("leifTraining.strength"), texts.Get("leifTraining.endurance"), texts.Get("leifTraining.agility"), texts.Get("leifTraining.coordination") },
            defaultIndex: 2, texts.Get("leifTraining.tooltip"));
        ShowPlayerStatusEffects = settings.Toggle("showPlayerStatusEffects", texts.Get("showPlayerStatusEffects"), true, texts.Get("showPlayerStatusEffects.tooltip"));
        ShowPlayerSkillCooldowns = settings.Toggle("showPlayerSkillCooldowns", texts.Get("showPlayerSkillCooldowns"), true, texts.Get("showPlayerSkillCooldowns.tooltip"));
        ItemWorker = settings.Toggle("itemWorker", texts.Get("itemWorker"), true, texts.Get("itemWorker.tooltip"));
        ContainerMutex = Server(settings.Toggle("containerMutex", texts.Get("containerMutex"), true, texts.Get("containerMutex.tooltip")));
        ItemRetention = Server(settings.Number("itemRetention", texts.Get("itemRetention"), 8640, min: -1, max: 999999, tooltip: texts.Get("itemRetention.tooltip")));
        DotForcesTurns = Server(settings.Toggle("dotForcesTurns", texts.Get("dotForcesTurns"), true, texts.Get("dotForcesTurns.tooltip")));
        TurnTimeout = Server(settings.Number("turnTimeout", texts.Get("turnTimeout"), 60, min: -1, max: 3600, tooltip: texts.Get("turnTimeout.tooltip")));
        // (The options' order is the rule's meaning: 0 auto, 1 manual - ServerSettings reads the index.)
        TurnMultiplier = Server(settings.Choice("turnMultiplier", texts.Get("turnMultiplier"),
            new[] { texts.Get("turnMultiplier.auto"), texts.Get("turnMultiplier.manual") },
            defaultIndex: Automatic, texts.Get("turnMultiplier.tooltip")));
        DayLength = Server(settings.Slider("dayLength", texts.Get("dayLength"), 1.0, min: 1.0, max: 8.0, step: 0.5, tooltip: texts.Get("dayLength.tooltip")));
        DayLength.Format = value => $"{value:0.0}x";
        StatusLength = Server(settings.Slider("statusLength", texts.Get("statusLength"), 1.0, min: 1.0, max: 8.0, step: 0.5, tooltip: texts.Get("statusLength.tooltip")));
        StatusLength.Format = value => $"{value:0.0}x";
        SharedIntel = Server(settings.Choice("sharedIntel", texts.Get("sharedIntel"),
            new[] { texts.Get("sharedIntel.none"), texts.Get("sharedIntel.partial") },
            defaultIndex: 1, texts.Get("sharedIntel.tooltip")));
        HostOnlySleep = Server(settings.Toggle("hostOnlySleep", texts.Get("hostOnlySleep"), false, texts.Get("hostOnlySleep.tooltip")));
        NpcSimulation = Server(settings.Slider("npcSimulation", texts.Get("npcSimulation"), 1.0, min: 0.1, max: 1.0, step: 0.1, tooltip: texts.Get("npcSimulation.tooltip")));
        NpcSimulation.Format = value => $"{value:0%}";
        PoiUpdateTime = Server(settings.Number("poiUpdateTime", texts.Get("poiUpdateTime"), -1, min: -1, max: 365, tooltip: texts.Get("poiUpdateTime.tooltip")));
        // The session's rules as the settings made them (ServerSettings reads this list, the packet traveling a
        // key and a value to each): 0.8.1's three - the mode and the two lengths, the lengths following the
        // players in the world while the mode is automatic, each saying what a move of them makes - and the
        // mod's own nine, each in the log's word.
        ServerRules.Add(new ServerRule(AllowTeamkill, value => value == 0 ? "none" : value == 1 ? "players block projectiles" : "on"));
        ServerRules.Add(new ServerRule(ContainerMutex, value => value != 0 ? "on" : "off"));
        ServerRules.Add(new ServerRule(ItemRetention, value => value < 0 ? "forever" : $"{value:0} turns"));
        ServerRules.Add(new ServerRule(DotForcesTurns, value => value != 0 ? "on" : "off"));
        ServerRules.Add(new ServerRule(TurnTimeout, value => value < 0 ? "never" : $"{value:0} s"));
        ServerRules.Add(new ServerRule(TurnMultiplier, value => value == Automatic ? "automatic" : "manual"));
        ServerRules.Add(new ServerRule(DayLength, value => $"x{value:0.0#}",
            follows: () => TurnMultiplier.Value == Automatic,
            followed: players => $"Automatic day length now x{players:0}: {players:0} in the world - a day of {2880 * players:0} turns to each player."));
        ServerRules.Add(new ServerRule(StatusLength, value => $"x{value:0.0#}",
            follows: () => TurnMultiplier.Value == Automatic,
            followed: players => $"Automatic status length now x{players:0}: {players:0} in the world - a 1440-turn blessing lasts {1440 * players:0} turns."));
        ServerRules.Add(new ServerRule(SharedIntel, value => value == 1 ? "partial" : "none"));
        ServerRules.Add(new ServerRule(HostOnlySleep, value => value != 0 ? "on" : "off"));
        ServerRules.Add(new ServerRule(NpcSimulation, value => $"{value:0%}"));
        ServerRules.Add(new ServerRule(PoiUpdateTime, value => value < 0 ? "the game's own" : $"{value:0} days"));
        OwnRules = settings.Text("ownRules", "ownRules", "", maxLength: 400);
        OwnRules.Visible = false;

        // Index each setting by the key it was created with, so the menu's page can look it up generically.
        _byKey["name"] = Name;
        _byKey["joinAddress"] = JoinAddress;
        _byKey["port"] = Port;
        _byKey["maxPlayers"] = MaxPlayers;
        _byKey["showNames"] = ShowNames;
        _byKey["partyFrames"] = PartyFrames;
        _byKey["showClock"] = ShowClock;
        _byKey["hideUiPlusClock"] = HideUiPlusClock;
        _byKey["partyOffsetX"] = PartyOffsetX;
        _byKey["partyOffsetY"] = PartyOffsetY;
        _byKey["partyScale"] = PartyScale;
        _byKey["turnUiOffsetX"] = TurnOffsetX;
        _byKey["turnUiOffsetY"] = TurnOffsetY;
        _byKey["turnUiScale"] = TurnScale;
        _byKey["turnDirection"] = TurnDirection;
        _byKey["partyHidden"] = PartyHidden;
        _byKey["nameplateEnabled"] = NameplateEnabled;
        _byKey["nameplateSize"] = NameplateSize;
        _byKey["nameplateOffsetX"] = NameplateOffsetX;
        _byKey["nameplateOffsetY"] = NameplateOffsetY;
        _byKey["nameplateColor"] = NameplateColor;
        _byKey["nameplateAlpha"] = NameplateAlpha;
        _byKey["mapPlayerMarkerColor"] = MapPlayerMarkerColor;
        _byKey["showOtherPlayersLogs"] = ShowOtherPlayersLogs;
        _byKey["teamkill"] = AllowTeamkill;
        _byKey["attackPlayerColor"] = AttackPlayerColor;
        _byKey["hoverPlayerColor"] = HoverPlayerColor;
        _byKey["showPlayerSkills"] = ShowPlayerSkills;
        _byKey["leifTraining"] = LeifTraining;
        _byKey["showPlayerStatusEffects"] = ShowPlayerStatusEffects;
        _byKey["showPlayerSkillCooldowns"] = ShowPlayerSkillCooldowns;
        _byKey["itemWorker"] = ItemWorker;
        _byKey["containerMutex"] = ContainerMutex;
        _byKey["itemRetention"] = ItemRetention;
        _byKey["dotForcesTurns"] = DotForcesTurns;
        _byKey["turnTimeout"] = TurnTimeout;
        _byKey["dayLength"] = DayLength;
        _byKey["statusLength"] = StatusLength;
        _byKey["turnMultiplier"] = TurnMultiplier;
        _byKey["sharedIntel"] = SharedIntel;
        _byKey["hostOnlySleep"] = HostOnlySleep;
        _byKey["npcSimulation"] = NpcSimulation;
        _byKey["poiUpdateTime"] = PoiUpdateTime;
    }

    /// <summary>Looks up a setting by the key it was registered with under ModSettings.</summary>
    public T? Get<T>(string key) where T : class
    {
        _byKey.TryGetValue(key, out var value);
        return value as T;
    }

    // A setting declared the server's (the host's) to set - the session's rules (ServerSettings) or what the
    // host alone carries (port, maxPlayers): the wrap marks it, at the line it's declared on. The settings
    // page asks IsServer as it builds a row, and puts the mark before the tooltip itself - Localization's
    // serverSide, read in the page's language - so no tooltip's text carries the mark written into it.
    private T Server<T>(T setting) where T : ModSetting
    {
        _server.Add(setting);
        return setting;
    }

    /// <summary>Whether a setting is the server's (the host's) to set: its tooltip carries the server mark.</summary>
    public bool IsServer(ModSetting setting) => _server.Contains(setting);
}
