using System;
using System.Globalization;
using StoneForge;

namespace StoneshardMP.Net;

/// <summary>The light a player carries - a lit torch, lantern or candelabrum - as the game makes it (scr_playerObjectEffectsUpdate):
/// which of the game's on-unit light effects it is (a lantern's 2749, a torch's 513, a candelabrum's), the place its light hangs
/// from them at rest (the effect's offsetBase - nothing of the swing is measured, a lantern's flame is the game's own to set
/// swinging on their stand-in), the flame the effect draws (a lantern's fire sprite, -1 where the effect draws none), and the
/// light itself (a spotlight's radius in cells, its colour - a tinted lantern's - and its brightness). Their stand-in in the
/// others' games gets that same effect made on it locally (PlayerLight.Apply): the game's own scripts then hang the light, swing
/// the flame and light the place there, as they do on the carrier. Radius 0: no light.</summary>
public readonly record struct PlayerLight(double Radius, int Colour, double Alpha, int OffsetX, int OffsetY, int Effect, int Flame)
{
    public bool Lit => Radius > 0;

    public override string ToString() => string.Join(":", Radius.ToString(CultureInfo.InvariantCulture),
        Colour.ToString(CultureInfo.InvariantCulture), Alpha.ToString(CultureInfo.InvariantCulture),
        OffsetX.ToString(CultureInfo.InvariantCulture), OffsetY.ToString(CultureInfo.InvariantCulture),
        Effect.ToString(CultureInfo.InvariantCulture), Flame.ToString(CultureInfo.InvariantCulture));

    // radius:colour:alpha:offsetX:offsetY:effect:flame. An older word - a light from before effects were named (three
    // fields, or five, or six with a place where the effect's name goes) - is taken for what it is: its numbers read, but
    // no effect named in it, so no effect is made of it and the stand-in carries no light rather than a wrong one. A
    // garbled word is no light at all.
    public static PlayerLight Parse(string text)
    {
        string[] p = text.Split(':');
        if (p.Length < 3
            || !double.TryParse(p[0], NumberStyles.Float, CultureInfo.InvariantCulture, out double radius)
            || !int.TryParse(p[1], NumberStyles.Integer, CultureInfo.InvariantCulture, out int colour)
            || !double.TryParse(p[2], NumberStyles.Float, CultureInfo.InvariantCulture, out double alpha))
            return default;
        int offsetX = 0, offsetY = 0, effect = 0, flame = -1;
        if (p.Length >= 5)
        {
            int.TryParse(p[3], NumberStyles.Integer, CultureInfo.InvariantCulture, out offsetX);
            int.TryParse(p[4], NumberStyles.Integer, CultureInfo.InvariantCulture, out offsetY);
        }
        if (p.Length >= 6)
            int.TryParse(p[5], NumberStyles.Integer, CultureInfo.InvariantCulture, out effect);
        if (p.Length >= 7 && int.TryParse(p[6], NumberStyles.Integer, CultureInfo.InvariantCulture, out int f))
            flame = f;
        return new PlayerLight(radius, colour, alpha, offsetX, offsetY, effect, flame);
    }

    // The equipment slots that carry the light: scr_playerObjectEffectsUpdate runs `with` the slot an item is in - the
    // game's own calls name the three by their object indices (4778 the right hand, 4780 the left, 4789 the belt) - and
    // keeps the effects it makes for that slot (a torch's flame and light, a candelabrum's, a lantern's) in the slot's
    // own effects_objects_ids_array. o_player has no such array of its own: read off it (as this did), no light ever
    // went out.
    private static readonly GameObjectId[] SlotObjects =
    [
        GameObjectId.o_inv_right_hand, GameObjectId.o_inv_left_hand, GameObjectId.o_inv_belt,
    ];

    /// <summary>Our player's strongest light (none if they carry none lit) - the strongest of the light effects the
    /// equipment slots hold (SlotObjects), naming the effect itself (so the others can make the same one), the place its
    /// light hangs from them at rest (the effect's offsetBase), and the light's radius, colour and brightness.</summary>
    public static PlayerLight Of()
    {
        PlayerLight best = default;
        foreach (GameObjectId slot in SlotObjects)
            foreach (Instance instance in Instances.All(slot, includeCulled: true))
            {
                if (instance.Get("effects_objects_ids_array").AsArray is not { } effects)
                    continue;
                using (effects)
                    foreach (GmValue value in effects)
                    {
                        Instance effect = Instance.Of(value), light = effect.Exists ? Instance.Of(effect.Get("light")) : default;
                        if (!light.Exists || light.Get("light_radius") is not { Kind: GmKind.Real } radius || radius.AsReal <= best.Radius)
                            continue;
                        int colour = light.Get("blend") is { Kind: GmKind.Real } blend ? blend.AsInt : -1;
                        double alpha = light.Get("alpha") is { Kind: GmKind.Real } a ? a.AsReal : -1;
                        int offsetX = effect.Get("offsetBaseX") is { Kind: GmKind.Real } bx ? (int)Math.Round(bx.AsReal) : 0;
                        int offsetY = effect.Get("offsetBaseY") is { Kind: GmKind.Real } by ? (int)Math.Round(by.AsReal) : 0;
                        // The flame the effect draws - a lantern's fire sprite (spriteIndexDraw true, its sprite_index set
                        // by the game's scr_onUnitEffectSpritesUpdate). A torch's and a candelabrum's light effects draw no
                        // sprite (spriteIndexDraw false), so they carry no flame here.
                        int flame = effect.Get("spriteIndexDraw") is { Kind: GmKind.Bool } draw && draw.AsBool
                            && effect.Get("sprite_index") is { Kind: GmKind.Real } si && si.AsInt >= 0 ? si.AsInt : -1;
                        best = new PlayerLight(radius.AsReal, colour, alpha, offsetX, offsetY, effect.Get("object_index").AsInt, flame);
                    }
            }
        return best;
    }

    /// <summary>A stand-in's light made this one: the game's own light effect the carrier has, made on the stand-in at the
    /// place theirs hangs from them. The effect's Create and its event_user(15) build the light child, and the game's own
    /// scripts hang it, swing a lantern's flame and light the place from there - nothing of the swing is measured or sent.</summary>
    public static void Apply(Instance standIn, ref Instance effect, ref PlayerLight current, PlayerLight wanted)
    {
        if (wanted == current && (!wanted.Lit || effect.Exists))
            return;
        // (The same light hung from another place - their hand's frame changes as they walk, a lantern's place with it:
        // moved, not made anew. The game's own positioning reads the effect's offsetBase every step
        // (scr_onUnitEffectsPositionUpdate), and the light goes with it from the next step.)
        if (wanted.Lit && effect.Exists && wanted.Effect == current.Effect && wanted.Flame == current.Flame
            && wanted.Radius == current.Radius && wanted.Colour == current.Colour && wanted.Alpha == current.Alpha)
        {
            current = wanted;
            effect.Set("offsetBaseX", wanted.OffsetX);
            effect.Set("offsetBaseY", wanted.OffsetY);
            return;
        }
        if (effect.Exists)
            Game.CallScript("scr_onUnitEffectDestroy", default, effect, false);
        effect = default;
        current = wanted;
        // (Not one of the game's on-unit effects - a light from before effects were named, misread as this - no effect is
        // made rather than a wrong one.)
        if (!wanted.Lit || wanted.Effect <= 0 || !Gm.ObjectIsAncestor(wanted.Effect, (int)GameObjectId.o_onUnitEffect))
            return;
        effect = Instance.Of(Game.CallScript("scr_onUnitEffectCreate", default, standIn, wanted.Effect,
            wanted.Effect == (int)GameObjectId.o_onUnitEffectLantern ? -58 : -1, wanted.OffsetX, wanted.OffsetY)).Persist();
        if (!effect.Exists)
            return;
        effect.Set("ownerIsGroundMax", 0);
        // (The flame the carrier's effect draws, set as the game sets it - scr_onUnitEffectSpritesUpdate, which puts the
        // sprite on the effect and its first frame, the game's own drawing of it then swinging with the pendulum. Only a
        // lantern's effect draws one; a torch's and a candelabrum's light effects draw no sprite, and carry no flame.)
        if (wanted.Flame >= 0)
            Game.CallScript("scr_onUnitEffectSpritesUpdate", default, effect, wanted.Flame, wanted.Flame, wanted.Flame);
        Instance light = Instance.Of(effect.Get("light"));
        if (!light.Exists)
            return;
        light.Set("light_radius", wanted.Radius);
        if (wanted.Colour >= 0)
        {
            light.Set("blend", wanted.Colour);
            light.Set("image_blend", wanted.Colour);
        }
        if (wanted.Alpha >= 0)
        {
            light.Set("alpha", wanted.Alpha);
            light.Set("lumalpha", wanted.Alpha);
        }
    }
}