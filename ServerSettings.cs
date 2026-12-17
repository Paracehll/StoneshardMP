using System;
using System.Linq;
using StoneForge;
using StoneshardMP.Features.Combat;
using StoneshardMP.Net;

namespace StoneshardMP;

// The rules of the game as the host's settings have them. The teamkill rule ("Teamkill": none, players block
// projectiles, or players harm players), "Enable Container Mutex Lock", "Status effects force turns", "Only the
// host can sleep", the two lengths (the day's, and the long statuses'), the shared rounds' timeout ("Turn
// timeout"), how much of a settlement's folk is
// simulated at once ("NPC simulation"), and how long places take to respawn ("POI update time") are the server's to set: every game runs them as the host has them, so a session behaves the same
// on every screen and one player's toggle can't quietly differ from another's. The settings themselves carry the
// word: the host puts a change of one out as it's applied, and to each player as they join; a client that
// receives it has the same value put in its own settings - its page shows the session's rules, and one of those
// rules touched while we're in the host's game goes back to the host's word. When the session is over, what the
// settings hold is ours again.
public sealed class ServerSettings
{
    private readonly Session _session;
    private readonly ChoiceSetting _allowTeamkill;
    private readonly ToggleSetting _containerMutex;
    private readonly NumberSetting _itemRetention;
    private readonly ToggleSetting _dotForcesTurns;
    private readonly NumberSetting _turnTimeout;
    private readonly SliderSetting _dayLength;
    private readonly SliderSetting _statusLength;
    private readonly ChoiceSetting _turnMultiplier;
    private readonly ChoiceSetting _sharedIntel;
    private readonly ToggleSetting _hostOnlySleep;
    private readonly SliderSetting _npcSimulation;
    private readonly NumberSetting _poiUpdateTime;
    private readonly Action<string> _log;
    // The host's last word on each rule, as a client heard it - nothing until the first packet comes (ours till
    // then). It is what a touched rule goes back to, so our touch of it never stands.
    private (int AllowTeamkill, bool ContainerMutex, int ItemRetention,
        bool DotForcesTurns, int TurnTimeout, double DayLength, double StatusLength, int TurnMultiplier, int SharedIntel,
        bool HostOnlySleep, double NpcSimulation, int PoiUpdateTime)? _heard;
    // What we've put out as the host (also what a joiner is told): our settings as of the last look.
    private (int AllowTeamkill, bool ContainerMutex, int ItemRetention,
        bool DotForcesTurns, int TurnTimeout, double DayLength, double StatusLength, int TurnMultiplier, int SharedIntel,
        bool HostOnlySleep, double NpcSimulation, int PoiUpdateTime) _published;
    // (Putting the host's word into the settings raises their Changed: not the host applying one - nothing to put
    // out, and none to go back.)
    private bool _syncing;
    // A change of ours isn't yet the word - it's a drag's middle step, most likely. The word goes when the value
    // has stood this long: the applied value, one packet, however many steps led to it.
    private const long ApplyAfterMs = 500;
    private bool _dirty;
    private long _dirtyAt;

    public ServerSettings(Session session, ChoiceSetting allowTeamkill,
        ToggleSetting containerMutex, NumberSetting itemRetention, ToggleSetting dotForcesTurns, NumberSetting turnTimeout,
        SliderSetting dayLength, SliderSetting statusLength, ChoiceSetting turnMultiplier, ChoiceSetting sharedIntel,
        ToggleSetting hostOnlySleep, SliderSetting npcSimulation, NumberSetting poiUpdateTime, Action<string> log)
    {
        _session = session;
        _allowTeamkill = allowTeamkill;
        _containerMutex = containerMutex;
        _itemRetention = itemRetention;
        _dotForcesTurns = dotForcesTurns;
        _turnTimeout = turnTimeout;
        _dayLength = dayLength;
        _statusLength = statusLength;
        _turnMultiplier = turnMultiplier;
        _sharedIntel = sharedIntel;
        _hostOnlySleep = hostOnlySleep;
        _npcSimulation = npcSimulation;
        _poiUpdateTime = poiUpdateTime;
        _log = log;
        _published = Current();
        // (A joiner starts the rules fresh: the host's word, before their first tick with us is done. Ours to
        // send only as the host - a client's PlayerJoined is the others' arrivals, nobody's to school.)
        session.PlayerJoined += player =>
        {
            if (session.Mode == Session.SessionMode.Host)
                session.Send(new HostSettingsPacket(_published.AllowTeamkill,
                    _published.ContainerMutex, _published.ItemRetention, _published.DotForcesTurns,
                    (float)_published.DayLength, (float)_published.StatusLength, _published.TurnMultiplier,
                    _published.SharedIntel, _published.HostOnlySleep, (float)_published.NpcSimulation, _published.TurnTimeout,
                    _published.PoiUpdateTime), player.Slot);
        };
        session.On<HostSettingsPacket>((_, packet) =>
        {
            _heard = (packet.AllowTeamkill, packet.ContainerMutex,
                packet.ItemRetention, packet.DotForcesTurns, packet.TurnTimeout, packet.DayLength, packet.StatusLength,
                packet.TurnMultiplier, packet.SharedIntel, packet.HostOnlySleep, packet.NpcSimulation, packet.PoiUpdateTime);
            Sync();
            _log($"The host's rules: teamkill {TeamkillName(packet.AllowTeamkill)}, the container mutex lock {(packet.ContainerMutex ? "on" : "off")}, player items kept {(packet.ItemRetention < 0 ? "forever" : $"{packet.ItemRetention} turns")}, status effects force turns {(packet.DotForcesTurns ? "on" : "off")}, turn timeout {(packet.TurnTimeout < 0 ? "never" : $"{packet.TurnTimeout} s")}, day length {packet.DayLength:0.0}x, status length {packet.StatusLength:0.0}x, turn multiplier {(packet.TurnMultiplier == Automatic ? "automatic" : "manual")}, shared intel {(packet.SharedIntel == 1 ? "partial" : "none")}, only the host can sleep {(packet.HostOnlySleep ? "on" : "off")}, NPC simulation {packet.NpcSimulation:0%}, POI update time {(packet.PoiUpdateTime < 0 ? "the game's own" : $"{packet.PoiUpdateTime} days")}");
        });
        // A rule applied - by the host's player or put in as theirs: the host's goes out, ours goes back.
        _allowTeamkill.Changed += _ => RuleChanged();
        _containerMutex.Changed += _ => RuleChanged();
        _itemRetention.Changed += _ => RuleChanged();
        _dotForcesTurns.Changed += _ => RuleChanged();
        _turnTimeout.Changed += _ => RuleChanged();
        _dayLength.Changed += _ => RuleChanged();
        _statusLength.Changed += _ => RuleChanged();
        _turnMultiplier.Changed += _ =>
        {
            // (Into automatic, what the two sliders hold is kept for Manual to find again; out of it, back it
            // goes - before the change is put out, so the one packet carries the restored values with the mode.)
            if (AutomaticLengths)
            {
                if (!_keeping)
                {
                    _keptDayLength = _dayLength.Value;
                    _keptStatusLength = _statusLength.Value;
                    _keeping = true;
                }
            }
            else if (_keeping)
            {
                _dayLength.Value = _keptDayLength;
                _statusLength.Value = _keptStatusLength;
                _keeping = false;
                _log($"Turn multiplier: manual - the day's length back at x{_keptDayLength:0.0#}, the statuses' at x{_keptStatusLength:0.0#}.");
            }
            RuleChanged();
        };
        _sharedIntel.Changed += _ => RuleChanged();
        _hostOnlySleep.Changed += _ => RuleChanged();
        _npcSimulation.Changed += _ => RuleChanged();
        _poiUpdateTime.Changed += _ => RuleChanged();
    }

    // The teamkill rule's levels, as the choice's options stand in MpSettings's order: 0 none - players can't be
    // harmed and are transparent to shots not aimed at them; 1 - a shot in flight may take a player on its line
    // of fire as its target; 2 - players are targets like any enemy. The levels take one another in.
    private const int TeamkillNone = 0, TeamkillBlock = 1, TeamkillOn = 2;

    // The rule's level as its name says it - the log lines' word for it.
    private static string TeamkillName(int level) => level switch
    {
        TeamkillNone => "none",
        TeamkillBlock => "players block projectiles",
        _ => "on",
    };

    // Whether players may harm players: the rule's top level. The setting (the choice) holds the whole rule - ours
    // till the host's first word, theirs after - and the two booleans the game reads are its levels.
    public bool AllowTeamkill => _allowTeamkill.Value == TeamkillOn;

    // Whether a shot in flight may take a player on its line of fire as its target: the middle level and up - the
    // top takes the players in the way of shots with it.
    public bool PlayerInterceptProjectiles => _allowTeamkill.Value >= TeamkillBlock;

    // Whether only one player at a time may have a container open: the same (ChestSync stops the second one's
    // opening).
    public bool ContainerMutex => _containerMutex.Value;

    // How many turns a player's dropped things last on the ground before the world clears each one, marked per
    // item as it drops (ItemRetention); -1 never clears them. Changed in play, the new length is put on the
    // things already lying there too, counted from each one's drop (ItemRetention). The same: the session's
    // ground loot behaves alike on every screen.
    public int ItemRetention => _itemRetention.Value;

    // Whether a turn-burning status effect (a bleed, a burn, a poison...) holds play in the turn phase while it
    // lasts (TurnReasons.Dots): the same, so nobody's ticks are hurried along by another's moves.
    public bool DotForcesTurns => _dotForcesTurns.Value;

    // How long (in seconds) a player in a shared round may go without acting before the round's owner skips
    // them (TurnRounds); -1 never skips anyone. The same everywhere, so a round runs by one clock.
    public int TurnTimeout => _turnTimeout.Value;

    // The "Turn multiplier" choice's automatic option - its first (MpSettings registers them in this order).
    private const int Automatic = 0;

    // How many players are in the world now: us, and everyone else in it with a state (as TurnTime counts them
    // for the sharing of a turn's time).
    private int Players => 1 + _session.Players.Count(p => p.State != null);

    // Whether the two lengths follow the party: "Turn multiplier" set to its automatic option. Each of them is
    // then the count of players in the world now - with three, x3 - written into the settings themselves as the
    // session's size moves, and back to what was there the moment Manual is chosen or the session is over.
    private bool AutomaticLengths => _turnMultiplier.Value == Automatic;

    // What the two lengths were before automatic took them over, kept for Manual to find again.
    private double _keptDayLength, _keptStatusLength;
    private bool _keeping;

    // How many turns a day takes, over the game's own 2880 (TurnTime scales each world turn's 30 seconds by it):
    // the same, so the sun sets for everyone at the same move. Automatic, the count of players now is what the
    // setting itself holds (Tick), so the page shows the rule as it runs.
    public double DayLength => _dayLength.Value;

    // How many turns the long-lasting statuses (food, prayers, drugs, medicines, training, the sleep's vigor...)
    // take, over their own (StatusLength): the same as the day's length - a meal feeds everyone alike, and
    // stretches with the day when the multiplier is automatic, the players now what the setting itself holds.
    public double StatusLength => _statusLength.Value;

    // How much of what players sense is shared ("Shared intel"): 0 none, or 1 partial - the game's "?" over what
    // another player sees (SenseSync). The same everywhere, so nobody's screen knows more than the rule allows.
    public int SharedIntel => _sharedIntel.Value;

    // Whether a bed only takes the host's sleep ("Only the host can sleep", SleepSync): the same, so a client's bed
    // says no exactly while the host's word does.
    public bool HostOnlySleep => _hostOnlySleep.Value;

    // How much of a settlement's folk is simulated at once ("NPC simulation", NpcSimulation): 1.0 all of them - the
    // game's own way; lower, fewer at once, the ones nearest a player first (NpcSimulation). The same, so whoever
    // runs each place runs its folk as the host's word has it.
    public double NpcSimulation => _npcSimulation.Value;

    // How long places take to respawn ("POI update time", in days): -1 the game's own tables - a settlement
    // 3 hours, a point of interest 4 to 28 by how wild it stands, growth 10 to 20 days; N every place the
    // game respawns taking N days (PoiUpdateTime). The same, so the world updates at one pace on every
    // screen.
    public int PoiUpdateTime => _poiUpdateTime.Value;

    // The host's word made ours: each rule's setting takes the value heard, so the settings page shows the
    // session's rules, and every game runs them off the same values.
    private void Sync()
    {
        if (_heard is not { } heard)
            return;
        _syncing = true;
        try
        {
            _allowTeamkill.Value = heard.AllowTeamkill;
            _containerMutex.Value = heard.ContainerMutex;
            _itemRetention.Value = heard.ItemRetention;
            _dotForcesTurns.Value = heard.DotForcesTurns;
            _turnTimeout.Value = heard.TurnTimeout;
            _dayLength.Value = heard.DayLength;
            _statusLength.Value = heard.StatusLength;
            _turnMultiplier.Value = heard.TurnMultiplier;
            _sharedIntel.Value = heard.SharedIntel;
            _hostOnlySleep.Value = heard.HostOnlySleep;
            _npcSimulation.Value = heard.NpcSimulation;
            _poiUpdateTime.Value = heard.PoiUpdateTime;
        }
        finally { _syncing = false; }
    }

    // A rule's setting was changed: as the host, ours are the rules - the change waits to stand (Tick), then out
    // to everyone; in the host's game, a rule of theirs isn't ours to set - theirs goes back in. With no session,
    // ours is ours: nothing.
    private void RuleChanged()
    {
        if (_syncing)
            return;
        if (_session.Mode == Session.SessionMode.Client)
            Sync();
        else
        {
            // (Not out yet: a drag's steps land one on another, and the word goes when the value has stood.)
            _dirty = true;
            _dirtyAt = Environment.TickCount64;
        }
    }

    // Host: our settings are the rules - any change of them out to everyone (none: nothing).
    private void Publish()
    {
        if (_session.Mode != Session.SessionMode.Host || _syncing)
            return;
        (int AllowTeamkill, bool ContainerMutex, int ItemRetention,
            bool DotForcesTurns, int TurnTimeout, double DayLength, double StatusLength, int TurnMultiplier, int SharedIntel,
            bool HostOnlySleep, double NpcSimulation, int PoiUpdateTime) now = Current();
        if (now == _published)
            return;
        _published = now;
        _session.Send(new HostSettingsPacket(now.AllowTeamkill, now.ContainerMutex,
            now.ItemRetention, now.DotForcesTurns, (float)now.DayLength, (float)now.StatusLength,
            now.TurnMultiplier, now.SharedIntel, now.HostOnlySleep, (float)now.NpcSimulation, now.TurnTimeout, now.PoiUpdateTime));
        _log($"Rules now: teamkill {TeamkillName(now.AllowTeamkill)}, the container mutex lock {(now.ContainerMutex ? "on" : "off")}, player items kept {(now.ItemRetention < 0 ? "forever" : $"{now.ItemRetention} turns")}, status effects force turns {(now.DotForcesTurns ? "on" : "off")}, turn timeout {(now.TurnTimeout < 0 ? "never" : $"{now.TurnTimeout} s")}, day length {now.DayLength:0.0}x, status length {now.StatusLength:0.0}x, turn multiplier {(now.TurnMultiplier == Automatic ? "automatic" : "manual")}, shared intel {(now.SharedIntel == 1 ? "partial" : "none")}, only the host can sleep {(now.HostOnlySleep ? "on" : "off")}, NPC simulation {now.NpcSimulation:0%}, POI update time {(now.PoiUpdateTime < 0 ? "the game's own" : $"{now.PoiUpdateTime} days")}");
    }

    private (int AllowTeamkill, bool ContainerMutex, int ItemRetention,
        bool DotForcesTurns, int TurnTimeout, double DayLength, double StatusLength, int TurnMultiplier, int SharedIntel,
        bool HostOnlySleep, double NpcSimulation, int PoiUpdateTime) Current()
        => (_allowTeamkill.Value, _containerMutex.Value, _itemRetention.Value,
            _dotForcesTurns.Value, _turnTimeout.Value, _dayLength.Value, _statusLength.Value, _turnMultiplier.Value, _sharedIntel.Value,
            _hostOnlySleep.Value, _npcSimulation.Value, _poiUpdateTime.Value);

    // Host or client, a look as each tick goes by finds a change of ours the events missed (none, as they're made:
    // the settings' own Changed says so). The host's automatic lengths ride here: the players now written into
    // both settings as the session's size moves - what was there first kept for Manual, and given back when the
    // session is over (the rules ours again) or automatic is off. A join and a leave is a change of the statuses'
    // length then (the status-length rule rescales the ones on by the share between the words), and the word out
    // to the others carries the players in it, as the day's does. A client leaves its sliders as the host's word
    // put them (Sync) while the session stands.
    public void Tick()
    {
        // (!Rooms.IsChanging: while the game is between rooms a player's state hides, and the count flaps - each
        // flap a rescale of the lengths (the ones on too, by the share between the words) and a word of it, four
        // lines a crossing. A few frames late is nothing; a flap rescaling every blessing on is.)
        if (_session.Mode == Session.SessionMode.Host && AutomaticLengths && !Rooms.IsChanging)
        {
            int players = Math.Max(1, Players);
            if (!_keeping)
            {
                _keptDayLength = _dayLength.Value;
                _keptStatusLength = _statusLength.Value;
                _keeping = true;
                _log($"Turn multiplier: automatic - the day's length and the statuses' follow the players in the world (x{players} now).");
            }
            if (_dayLength.Value != players)
            {
                _dayLength.Value = players;
                _log($"Automatic day length now x{players}: {players} in the world - a day of {2880 * players} turns to each player.");
            }
            if (_statusLength.Value != players)
            {
                _statusLength.Value = players;
                _log($"Automatic status length now x{players}: {players} in the world - a 1440-turn blessing lasts {1440 * players} turns.");
            }
        }
        else if (_keeping && (_session.Mode == Session.SessionMode.Idle || !AutomaticLengths))
        {
            _dayLength.Value = _keptDayLength;
            _statusLength.Value = _keptStatusLength;
            _keeping = false;
            _log($"The session over - the day's length back at x{_keptDayLength:0.0#}, the statuses' at x{_keptStatusLength:0.0#}.");
        }
        // (The events might be missed - the settings' own Changed says so, but a look costs nothing: a divergence
        // is a change the same as a drag. Either way the word waits for the value to stand, then goes once.)
        if (!_dirty && _session.Mode == Session.SessionMode.Host && Current() != _published)
            RuleChanged();
        if (_dirty && Environment.TickCount64 - _dirtyAt >= ApplyAfterMs)
        {
            _dirty = false;
            Publish();
        }
    }
}
