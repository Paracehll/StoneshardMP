using System;
using System.Linq;
using StoneForge;
using StoneshardMP.Features.Areas;
using StoneshardMP.Features.Players;
using StoneshardMP.Net;

// Every noise in the game - a step, a blow, a door, something broken, a spell: whoever's in range hears it.
[assembly: HookScript(nameof(Scripts.scr_noise_produce))]

namespace StoneshardMP.Features.Combat;

// Noise where players are together. The game's noise (scr_noise_produce: how loud, at which cell, from what) is heard by
// the units in range in the game that made it - and a follower's units are the owner's copies, their AI off, so a
// follower's footsteps, fights and spells woke nobody: only the owner's own noise did. Now a follower's own noise - made
// by its player, its summon, or anything of theirs (CombatSync.IsOursDeep) - goes to the owner, which makes it there,
// from the follower's stand-in: the owner's units turn, investigate, wake, as for the owner's own.
// Enemy noises (detection roar, combat sounds) are broadcast by the area owner to ALL players in the area.
public sealed class NoiseSync
{
    private readonly Session _session;
    private readonly AreaOwnership _ownership;
    private readonly PlayerManager _players;
    private readonly Func<bool> _inSharedWorld;
    // Owner: making a follower's noise (not one of ours to send).
    private bool _replaying;

    public NoiseSync(ModContext context, Session session, AreaOwnership ownership, PlayerManager players, Func<bool> inSharedWorld)
    {
        _session = session;
        _ownership = ownership;
        _players = players;
        _inSharedWorld = inSharedWorld;
        session.On<NoisePacket>(Receive);
        Scripts.scr_noise_produce.Before(context, call =>
        {
            Produced(call);
            return false;
        });
    }

    // A noise was produced locally.
    // - Follower: our player's/follower's/summon's noise → send to owner (existing behavior).
    // - Owner: enemy noise (detection roar, etc.) → broadcast to all other players in the area.
    private void Produced(ScriptCall call)
    {
        if (_replaying || !_session.Connected || !_inSharedWorld() || call.Args.Length < 3)
            return;

        // Determine the source of the noise.
        Instance source = call.Args.Length > 3 && !call.Args[3].IsUndefined ? Handles.Owner(call.Args[3]) : call.Self;
        // (Kept, as IsOursDeep: what a script lends as its self can be a handle that isn't an instance.)
        source = Handles.Kept(source);
        bool isOurNoise = CombatSync.IsOursDeep(source);
        bool isEnemy = !source.IsNone && source.Exists && Gm.ObjectIsAncestor(source.Get("object_index").AsInt, (int)GameObjectId.o_enemy);

        GmValue faction = Game.Global["__noise_faction_key"];
        string factionStr = faction.Kind == GmKind.String ? faction.AsString : "Any";

        if (_ownership.Role == AreaRole.Follower)
        {
            // Follower: only send our own noises to the owner.
            if (!isOurNoise)
                return;

            _session.Send(new NoisePacket((float)call.Args[0].AsReal, (short)call.Args[1].AsReal, (short)call.Args[2].AsReal,
                factionStr), _ownership.Owner);
        }
        else if (_ownership.Role == AreaRole.Owner)
        {
            // Owner: broadcast enemy noises (detection roars, combat sounds) to all followers.
            // Also broadcast our own player's noises for consistency (they'll hear it locally anyway).
            if (isEnemy || isOurNoise)
            {
                foreach (var other in _ownership.Others)
                {
                    _session.Send(new NoisePacket((float)call.Args[0].AsReal, (short)call.Args[1].AsReal, (short)call.Args[2].AsReal,
                        factionStr), other);
                }
            }
        }
    }

    // Receive a noise packet and replay it locally.
    private void Receive(RemotePlayer from, NoisePacket noise)
    {
        if (!Gm.InGame)
            return;

        // Follower receives from owner (enemy noises, owner's player noises).
        // Owner receives from followers (their noises).
        bool isOwner = _ownership.Role == AreaRole.Owner;
        bool fromOwner = from.Slot == _ownership.Owner;
        bool fromFollower = _ownership.Others.Contains(from.Slot);

        if (isOwner && !fromFollower) return; // Owner only accepts from followers.
        if (!isOwner && !fromOwner) return;   // Followers only accept from owner.

        Instance standIn = isOwner ? _players.UnitOf(from.Slot) : _players.UnitOf(_ownership.Owner);
        GmValue previous = Game.Global["__noise_faction_key"];
        _replaying = true;
        try
        {
            Game.Global["__noise_faction_key"] = noise.Faction;
            Game.CallScript("scr_noise_produce", standIn.IsNone ? default : standIn, noise.Power, noise.CellX, noise.CellY,
                standIn.IsNone ? (GmValue)(-4) : (GmValue)standIn);
        }
        finally
        {
            Game.Global["__noise_faction_key"] = previous;
            _replaying = false;
        }
    }
}
