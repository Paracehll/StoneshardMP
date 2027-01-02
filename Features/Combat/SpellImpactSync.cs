using System;
using LiteNetLib;
using StoneForge;
using StoneshardMP.Features.Areas;
using StoneshardMP.Features.Players;
using StoneshardMP.Features.Summons;
using StoneshardMP.Net;

namespace StoneshardMP.Features.Combat;

// scr_skill_damage gives the target a directional flash even on a full block, before any
// scr_simple_damage. Send that visual alongside the spell sprites, independently of the
// ordered damage and status packets and of when the client binds the caster to its roster.
internal sealed class SpellImpactSync
{
    private const int Flash = 200;
    private readonly Session _session;
    private readonly AreaOwnership _ownership;
    private readonly PlayerManager _players;
    private readonly Func<bool> _inSharedWorld, _allowTeamkill;

    public SpellImpactSync(ModContext context, Session session, AreaOwnership ownership, PlayerManager players,
        Func<bool> inSharedWorld, Func<bool> allowTeamkill)
    {
        _session = session;
        _ownership = ownership;
        _players = players;
        _inSharedWorld = inSharedWorld;
        _allowTeamkill = allowTeamkill;
        // FriendlyFire declares the hook and measures block recovery separately.
        Scripts.scr_skill_damage.After(context, Landed);
        session.On<SpellImpactPacket>(Receive);
    }

    private void Landed(ScriptCall call)
    {
        if (!_session.Connected || !Gm.InGame || !_inSharedWorld() || Rooms.IsChanging
            || Handles.Kept(call.Self) is not { Exists: true } spell)
            return;
        // Shells pass their target explicitly. Area impacts often use the script's default (self.target).
        Instance target = Instance.Of(call.Args.Length > 0 && !call.Args[0].IsUndefined ? call.Args[0] : spell.Get("target"));
        if (!target.Exists || target.Get("object_index").AsInt != _players.ObjectIndex
            || target.Get("mp_slot") is not { Kind: GmKind.Real } slot || slot.AsInt == _session.Slot
            || slot.AsInt is < 0 or >= Session.MaxPlayers)
            return;
        // Early exits also return zero, but only a resolved hit sets the flash.
        if (call.Result.AsReal <= 0 && target.Get("diss").AsReal != Flash)
            return;
        bool ours = CombatSync.IsOursDeep(spell);
        if (ours ? !_allowTeamkill() : _ownership.Role != AreaRole.Owner)
            return;
        if (OurPlayer.Place is not { } place)
            return;
        GmValue summon = target.Get("mp_summon");
        var impact = new SpellImpactPacket(place, summon.IsUndefined ? -1 : (long)summon.AsReal,
            !ours, (float)target.Get("drawdir").AsReal);
        _session.Send(impact, slot.AsInt, DeliveryMethod.ReliableUnordered);
    }

    private void Receive(RemotePlayer from, SpellImpactPacket impact)
    {
        if (!Gm.InGame || !_inSharedWorld() || Rooms.IsChanging || OurPlayer.Place != impact.Place
            || !float.IsFinite(impact.Direction) || impact.SummonId is < -1 or >= int.MaxValue)
            return;
        if (impact.FromUnit ? _ownership.Role != AreaRole.Follower || from.Slot != _ownership.Owner : !_allowTeamkill())
            return;
        Instance target = impact.SummonId < 0 ? OurPlayer.Instance : Instance.FromId((int)impact.SummonId);
        if (!target.Exists || target.Get("HP").AsReal <= 0 || (impact.SummonId >= 0 && !SummonSync.IsOurs(target)))
            return;

        // Combat.Hit may already have raised diss. Keep the stronger reaction and let the native
        // updater reuse hit_effect_id, just as it does in the player's End Step.
        target["drawdir"] = impact.Direction;
        target["diss"] = Math.Max(Flash, target.Get("diss").AsReal);
        Game.CallScript("scr_unit_hit_update", target);
    }
}
