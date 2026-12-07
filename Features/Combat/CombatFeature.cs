using System;
using StoneForge;
using StoneshardMP.Features.Areas;
using StoneshardMP.Features.Log;
using StoneshardMP.Features.Players;
using StoneshardMP.Features.Sounds;
using StoneshardMP.Net;

namespace StoneshardMP.Features.Combat;

// Combat where players are together, all of it: each game resolves its own character's fights, the owner's units the
// real ones (CombatSync); a follower's noise - steps, fights, spells - heard by the owner's units, from its stand-in
// (NoiseSync); a follower's Determination striking the owner's units that come into its marks (MarkStrikes); an enemy
// turning on a player beside it rather than chasing another (EnemyTargeting); a follower's arrows stuck in the owner's
// units, dropped with them (StuckArrows). Damage that isn't an attack - a projectile, a spell, a throw - goes both ways
// through CombatSync as it's dealt.
public sealed class CombatFeature
{
    private readonly CombatSync _sync;
    private readonly NoiseSync _noise;
    private readonly MarkStrikes _markStrikes;
    private readonly EnemyTargeting _targeting;
    private readonly StuckArrows _stuckArrows;
    private readonly FriendlyFire _friendlyFire;

    public CombatFeature(ModContext context, Session session, AreaUnits areaUnits, AreaOwnership ownership, PlayerManager players,
        FrameLogSync frameLog, SoundSync sounds, Func<bool> inSharedWorld, Func<bool> allowTeamkill)
    {
        _sync = new CombatSync(context, session, areaUnits, ownership, players, frameLog, sounds, inSharedWorld, allowTeamkill);
        _noise = new NoiseSync(context, session, ownership, players, inSharedWorld);
        _markStrikes = new MarkStrikes(context);
        _targeting = new EnemyTargeting(context, ownership, players, inSharedWorld);
        _stuckArrows = new StuckArrows(context, session, areaUnits, ownership, inSharedWorld);
        _friendlyFire = new FriendlyFire(context, session, players, inSharedWorld);
    }

    /// <summary>What's kept about fights under way, forgotten (a session's end).</summary>
    public void Clear() => _sync.Clear();

    /// <summary>Owner: a unit a follower's Planar Exchange just swapped - PlayerManager's MakeWay leaves it (see
    /// CombatSync.JustSwapped).</summary>
    public bool JustSwapped(Instance unit) => _sync.JustSwapped(unit);
}
