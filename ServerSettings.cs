using System;
using StoneForge;
using StoneshardMP.Features.Combat;
using StoneshardMP.Net;

namespace StoneshardMP;

// The rules of the game as the host's settings have them. "Allow teamkill" and "Player intercept projectiles"
// are the server's to set: every game runs them as the host has them, so a session behaves the same on every
// screen and one player's toggle can't quietly differ from another's. The host puts its values out when they
// change (Tick) and to each player as they join; a client keeps the last ones heard and falls back to its own
// settings until the first arrive (and when the session is over, when only our own game runs, they're ours
// again). The settings themselves stay where they were - port and the player limit are the host's alone anyway,
// and the personal ones (name, nameplates, logs) were never anyone else's business.
public sealed class ServerSettings
{
    private readonly Session _session;
    private readonly Func<bool> _localAllowTeamkill;
    private readonly Func<bool> _localIntercept;
    private readonly Action<string> _log;
    // The host's last word on each rule, as a client heard it - nothing until the first packet comes.
    private (bool AllowTeamkill, bool PlayerInterceptProjectiles)? _heard;
    // What we've put out as the host (also what a joiner is told): our settings as of the last look.
    private (bool AllowTeamkill, bool PlayerInterceptProjectiles) _published;

    public ServerSettings(Session session, Func<bool> localAllowTeamkill, Func<bool> localIntercept, Action<string> log)
    {
        _session = session;
        _localAllowTeamkill = localAllowTeamkill;
        _localIntercept = localIntercept;
        _log = log;
        _published = (_localAllowTeamkill(), _localIntercept());
        // (A joiner starts the rules fresh: the host's word, before their first tick with us is done. Ours to
        // send only as the host - a client's PlayerJoined is the others' arrivals, nobody's to school.)
        session.PlayerJoined += player =>
        {
            if (session.Mode == Session.SessionMode.Host)
                session.Send(new HostSettingsPacket(_published.AllowTeamkill, _published.PlayerInterceptProjectiles), player.Slot);
        };
        session.On<HostSettingsPacket>((_, packet) =>
        {
            _heard = (packet.AllowTeamkill, packet.PlayerInterceptProjectiles);
            _log($"The host's rules: teamkill {(packet.AllowTeamkill ? "on" : "off")}, players intercept projectiles {(packet.PlayerInterceptProjectiles ? "on" : "off")}");
        });
    }

    // Whether players may harm players: ours as the host, theirs as the host has said (our own settings until
    // the first word arrives - the host puts it out the moment we're in).
    public bool AllowTeamkill
        => _session.Mode == Session.SessionMode.Client && _heard is { } heard ? heard.AllowTeamkill : _localAllowTeamkill();

    // Whether a shot in flight may take a player on its line of fire as its target: the same, as the host says.
    public bool PlayerInterceptProjectiles
        => _session.Mode == Session.SessionMode.Client && _heard is { } heard ? heard.PlayerInterceptProjectiles : _localIntercept();

    // Host: our settings are the rules - put any change of them out to the session.
    public void Tick()
    {
        if (_session.Mode != Session.SessionMode.Host)
            return;
        (bool AllowTeamkill, bool PlayerInterceptProjectiles) now = (_localAllowTeamkill(), _localIntercept());
        if (now == _published)
            return;
        _published = now;
        _session.Send(new HostSettingsPacket(now.AllowTeamkill, now.PlayerInterceptProjectiles));
        _log($"Rules now: teamkill {(now.AllowTeamkill ? "on" : "off")}, players intercept projectiles {(now.PlayerInterceptProjectiles ? "on" : "off")}");
    }
}
