using System;
using System.Globalization;
using System.Linq;
using StoneForge;
using StoneshardMP.Features.Players;
using StoneshardMP.Net;

// The game's sleep (a bed's skip-time panel, a jail bed): whoever sleeps starts the fade everyone shares.
[assembly: HookScript(nameof(Scripts.scr_smoothSaveSleep))]
// (And the vigor it gives - o_b_fresh, through the game's modifier script - for everyone the sleep rests.)
[assembly: HookScript(nameof(Scripts.scr_modifier_change))]
// (And how it rests the sleeper - fatigue, health, energy, pain, hunger and thirst over the hours - for the others too.)
[assembly: HookScript(nameof(Scripts.scr_lifeParamsUpdate))]

namespace StoneshardMP.Features.Clock;

// Sleep in a shared world: anyone sleeps, and everyone sleeps with it - unless the host's rule "Only the host can
// sleep" (ServerSettings) puts the older way back, a client's bed only saying no.
// - Any player's sleep (the host's, a client's - a bed is nobody's to refuse while the rule lets them sleep) fades
//   every other player out with it ("<name> is sleeping..."), and when the sleeper wakes they fade back in at its
//   clock - its hours are the world's. The host's clock is taken as it is; another player's only forward (its world
//   kept ours while it slept, so its wake is behind ours at most by the last frames of play - and what it is behind,
//   we don't take back).
// - Waking, everyone rests as the sleeper did, wherever they are (scr_lifeParamsUpdate: fatigue, health and energy
//   restored, pain eased, hunger and thirst grown over the hours - the bed's own rates, nightmares' halving, a jail
//   bed's plainer rest) and wakes with the vigor it gave (o_b_fresh: the same turns, and the same most; none after a
//   poor bed or nightmares). The rule on, the vigor stays the sleeper's neighbours' alone, as it was before - the
//   rest everyone's still.
// - A time that jumps without a sleep (a fast travel: o_sleepController too) is sent the same way, without the fade
//   or the rest.
// - The sleeper gone with its sleep under way (a crash, a kick): out of the dark - its sleep went with it.
public sealed class SleepSync
{
    private readonly Session _session;
    private readonly Func<bool> _inSharedWorld;
    private readonly Func<bool> _hostOnly;
    private readonly ModLocalization _texts;
    // The sleeper (any of us): the game's sleep (or travel) under way, and whether it's a sleep (the others faded).
    private bool _was, _sleeping;
    // The sleeper: where we slept, and the vigor our sleep gave us (its turns and most; 0: none yet).
    private string _sleptAt = "";
    private double _vigor, _vigorMax;
    // The sleeper: how our sleep rested us (scr_lifeParamsUpdate's arguments, its defaults filled in; null: not yet).
    private double[]? _rest;
    // (scr_lifeParamsUpdate's defaults: every rate 1 but immunity's, 0.)
    private static readonly double[] RestDefaults = { 0, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1 };
    // Faded out for another player's sleep, and whose it is (the host's has no player of its own: its dark goes with
    // the session).
    private bool _faded;
    private RemotePlayer? _darkPlayer;

    public SleepSync(ModContext context, Session session, Func<bool> inSharedWorld, Func<bool> hostOnlySleep)
    {
        _session = session;
        _inSharedWorld = inSharedWorld;
        _hostOnly = hostOnlySleep;
        _texts = context.Localization;
        session.On<SleepPacket>(Receive);
        Scripts.scr_smoothSaveSleep.Before(context, call =>
        {
            // (A sleep - a bed's types, 0-5 - not the caravan's travel, 13 and 14, which goes through it too: its time
            // comes as the sleeper's clock, without the fade. The rule on, only the host's is the world's to tell.)
            if ((!_hostOnly() || _session.Mode == Session.SessionMode.Host)
                && call.Args.Length >= 2 && call.Args[1].Kind == GmKind.Real && call.Args[1].AsReal is >= 0 and <= 5)
            {
                _sleeping = true;
                _sleptAt = OurPlayer.Place ?? "";
                _vigor = _vigorMax = 0;
                _rest = null;
            }
            return false;
        });
        // (Our sleep's rest, as it's given.)
        Scripts.scr_lifeParamsUpdate.Before(context, call =>
        {
            if (_sleeping)
            {
                var rest = (double[])RestDefaults.Clone();
                for (int i = 0; i < rest.Length && i < call.Args.Length; i++)
                    if (call.Args[i].Kind is GmKind.Real or GmKind.Bool)
                        rest[i] = call.Args[i].AsReal;
                _rest = rest;
            }
            return false;
        });
        // (Our sleep's vigor, as it's given: scr_modifier_change(o_player, o_b_fresh, turns, most).)
        Scripts.scr_modifier_change.Before(context, call =>
        {
            if (_sleeping && call.Args.Length >= 4
                && call.Args[1].Kind == GmKind.Real && call.Args[1].AsInt == (int)GameObjectId.o_b_fresh)
            {
                _vigor = call.Args[2].AsReal;
                _vigorMax = call.Args[3].AsReal;
            }
            return false;
        });
        // (The rule on, a client's bed only says so - its hours would be its own, and the world's time is the host's.)
        foreach (string bed in new[] { "c_bed_sleep", "c_bed_sleep_jail" })
            context.OnCode($"gml_Object_{bed}_Other_10", before: (_, _) => Refused());
    }

    // The rule on, a client in the host's world at a bed: no.
    private bool Refused()
    {
        if (!_hostOnly() || _session.Mode != Session.SessionMode.Client || !_inSharedWorld())
            return false;
        string host = _session.Players.FirstOrDefault(p => p.Slot == 0)?.Name ?? "the host";
        Gm.AudioPlaySound(Sound.snd_mouse_skill_denied, 4);
        Game.CallScript("scr_actionsLogAddMessage", default, _texts.Get("sleep.onlyHost", host));
        return true;
    }

    public void Clear()
    {
        _was = _sleeping = false;
        _darkPlayer = null;
        Unfade();
    }

    // The sleeper, each frame: our sleep starting (the others fade out), and ending (they fade in, at our clock). A
    // player we faded for gone - a crash, a kick, or their slot taken again - takes its dark with it (the host's goes
    // with the session).
    public void Tick()
    {
        if (_faded && (!_session.Connected
            || _darkPlayer is RemotePlayer gone && !_session.Players.Contains(gone)))
            Unfade();
        // (A client's sleep is its own to tell: only in the host's world is it the world's sleep.)
        if (_session.Mode == Session.SessionMode.Idle || !_session.Connected
            || (_session.Mode == Session.SessionMode.Client && !_inSharedWorld())
            || (_hostOnly() && _session.Mode != Session.SessionMode.Host))
        {
            _was = _sleeping = false;
            return;
        }
        bool now = Gm.InstanceExists(GameObjectId.o_sleepController);
        if (now && !_was && _sleeping)
            _session.Send(new SleepPacket(true, GameClock.Snapshot(), _sleptAt, 0, 0));
        else if (!now && _was)
        {
            string rest = _sleeping && _rest != null ? string.Join(",", _rest.Select(r => r.ToString("R", CultureInfo.InvariantCulture))) : "";
            _session.Send(new SleepPacket(false, GameClock.Snapshot(), _sleeping ? _sleptAt : "", _sleeping ? _vigor : 0,
                _sleeping ? _vigorMax : 0, rest));
            _sleeping = false;
        }
        _was = now;
    }

    private void Receive(RemotePlayer from, SleepPacket packet)
    {
        if (!_inSharedWorld())
            return;
        // (The rule on, only the host's sleep is the world's - nobody else's clock or rest comes in.)
        if (_hostOnly() && from.Slot != 0)
            return;
        if (packet.Asleep)
        {
            // (Their sleep begun: into the dark with them, till they wake.)
            _darkPlayer = from.Slot == 0 ? null : from;
            _faded = true;
            Blackout.Show(_texts.Get("sleep.other", from.Name));
            return;
        }
        // Waking: their hours are the world's. The host's clock is ours to take as it is; another player's only moves
        // it forward - a sleep that ended behind the play we got through doesn't take the clock back.
        if (from.Slot == 0)
            WorldClock.ApplyClock(packet.Clock);
        else
            WorldClock.ApplyClockForward(packet.Clock);
        // Everyone rests as the sleeper did, wherever they are: its hours at its bed's rates. Its vigor too - the
        // rule on, only whoever slept beside the sleeper's bed, as it was before the rule.
        if (StoneForge.Player.Exists && Rest(packet.Rest) is { } rest)
            Game.CallScript("scr_lifeParamsUpdate", default, rest.Select(r => (GmValue)r).ToArray());
        bool beside = packet.Place.Length > 0 && OurPlayer.Place == packet.Place;
        if (packet.Vigor > 0 && StoneForge.Player.Exists && (!_hostOnly() || beside))
            Game.CallScript("scr_modifier_change", default, StoneForge.Player.Instance, (int)GameObjectId.o_b_fresh, packet.Vigor, packet.VigorMax);
        Unfade();
    }

    // How we rest for a sleep: as the sleeper did - its rates, the morale and sanity among them (where everyone stood
    // is the vigor's business, not the rest's). Null: no sleep's rest sent (a fast travel, an older player).
    private static double[]? Rest(string sent)
    {
        string[] parts = sent.Split(',');
        if (sent.Length == 0 || parts.Length != RestDefaults.Length)
            return null;
        var rest = new double[parts.Length];
        for (int i = 0; i < parts.Length; i++)
            if (!double.TryParse(parts[i], NumberStyles.Float, CultureInfo.InvariantCulture, out rest[i]))
                return null;
        return rest[0] <= 0 ? null : rest;
    }

    private void Unfade()
    {
        if (_faded)
            Blackout.Hide();
        _faded = false;
    }
}
