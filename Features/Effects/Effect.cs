using StoneForge;

namespace StoneshardMP.Features.Effects;

// One harmless remote visual effect. It has no parent and replaces its draw, so the game's real spell/hit/projectile
// code never runs here; EffectManager supplies exactly the sprite properties received over the network.
public sealed class Effect : GameObject
{
    private readonly EffectManager _manager;

    public Effect(EffectManager manager) : base("effect", "") => _manager = manager;

    protected override void OnCreate(Instance self)
    {
        self["image_speed"] = 0;
        self["mp_life"] = 60;
    }

    // A lit echo is in the game's light pass by now (SetLight listed its id); out it goes as it's destroyed, or the
    // id stays in the pass's list for it to read - the game's own light users are never destroyed by the mod, so
    // nothing else takes theirs out, and an id the game reuses keeps the entry alive for one that's gone.
    protected override void OnDestroy(Instance self) => EffectManager.DropLight(self);

    protected override void OnStep(Instance self) => _manager.Step(self);
}
