namespace StoneshardMP.Features.GroundEffects;

public enum GroundEffectChangeKind : byte
{
    Added,
    Request,
    // (A follower's player stepped on the owner's mark - its summoning circle - and the owner puts it out.)
    Removed,
}
