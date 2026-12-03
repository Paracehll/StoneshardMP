using System;
using System.Collections.Generic;
using System.Linq;
using LiteNetLib;
using LiteNetLib.Utils;
using StoneForge;
using StoneshardMP.Features.Players;
using StoneshardMP.Features.Combat;
using StoneshardMP.Net;

// The game's one-off animations - a spell's flash on its target (scr_animationCreate), a cast over the caster
// (scr_guiAnimation): hooked to know which our player's spells made.
[assembly: HookScript(nameof(Scripts.scr_animationCreate))]
[assembly: HookScript(nameof(Scripts.scr_guiAnimation))]

namespace StoneshardMP.Features.Effects;

// Streams the visible, sprite-only side of effects, and of projectiles in flight - an arrow or bolt (a shot's, or a
// missile spell's), a thrown net. The source objects stay entirely local: receiving games make an Effect (no parent,
// no game logic) and refresh its draw properties until it ends.
public sealed class EffectManager
{
    private const int MaxEffects = 64;
    private const int RemoteLifetimeFrames = 60;
    private static readonly string[] Roots =
    {
        "c_hit_parent", "o_spells", "o_shell", "o_spellbirth_ext", "c_buff_anim", "o_onUnitEffectSprite",
        // One-off animations: spell flashes, knockback lean-back (6189), level up, scan, roar, etc.
        "o_simple_animation_object", "o_gui_animation",
        // A projectile exists in the game that fired it alone: the games its hit lands in take the damage as packets
        // (an arrow's hit is scr_simple_damage, no attack to replay), and make no projectile of their own - so
        // streaming it shows the flight there, and nothing is ever drawn twice. (Thrown items fly already, as the
        // item LootSync carries along the arc; a spell's shell is o_shell above.)
        "o_arrow", "o_net_throw",
        // A spell's, or a skill's, impact flash (scr_skill_create_impact): made in the game whose action it is alone -
        // a missile's burst on its target, a swipe's flash. The games the hit lands in take the damage as packets and
        // make no flash of their own, so streaming it shows the burst there, and nothing is ever drawn twice. (Its
        // children - an AOE spell's o_spellimpact_damage, o_flamewave_spellimpact - draw with it, and stream too. The
        // scorch and sparks a burst leaves are left out: the fire flask's are remade by BombSync, and streaming them
        // would double them there.)
        "o_spellimpact",
        // A spell's, or a skill's, cast animation - its "birth" (scr_cast_spell, scr_cast_aoe_spell): the flash that
        // plays over its caster while the spell gathers, Impulse's burst around them among them. Made in the game
        // whose cast it is alone - the games the spell's damage lands in take it as packets and make no birth of
        // their own - so streaming it shows the cast there, and nothing is ever drawn twice. Only its ext family
        // (o_spellbirth_ext, above) streamed until now: a client's Impulse - a plain o_spellbirth child - showed the
        // hits landing on the units near them, but never the cast itself. (The scorch and sparks a cast leaves are
        // left out, as the impact's are.)
        "o_spellbirth",
        // The Examine Surroundings skill's searching sweep (o_trap_search's alarm): made over its examiner in the
        // game whose skill it is alone, under no family the roots above reach - so it was never seen elsewhere. (Its
        // sound goes from SoundSync, hooked to the same alarm.)
        "o_search_effect",
    };

    private readonly ModContext _context;
    private readonly Session _session;
    private readonly Effect _effect;
    // Current local source IDs. A missing source gets an EffectEnd packet on the following frame.
    private readonly HashSet<int> _sent = new();
    // (sender slot, sender's instance ID) -> our harmless echo.
    private readonly Dictionary<(int Slot, int Id), Instance> _remote = new();
    // Our player's spells' one-off animations (o_simple_animation_object, o_gui_animation): not every one - the game makes
    // most in every game alike (a hit, a death) - only those made by something of our player's, or inside our Planar
    // Exchange (its flashes are made on its targets). Streamed as the others are, while they last.
    private readonly HashSet<Instance> _ours = new();
    private int _ourSpell;

    public EffectManager(ModContext context, Session session)
    {
        _context = context;
        _session = session;
        _effect = new Effect(this);
        context.Objects.Add(_effect);
        session.On<EffectPacket>(Receive);
        session.On<EffectEndPacket>(End);
        session.PlayerLeft += player => Forget(player.Slot);
        Scripts.scr_animationCreate.After(context, Made);
        Scripts.scr_guiAnimation.After(context, Made);
        context.OnCode("gml_Object_o_planar_exchange_Alarm_0",
            before: (exchange, _) =>
            {
                if (!exchange.IsNone && CombatSync.IsOursDeep(exchange))
                    _ourSpell++;
                return false;
            },
            after: (exchange, _) =>
            {
                if (_ourSpell > 0)
                    _ourSpell--;
            });
    }

    // An animation made: ours to stream if our player's spell made it.
    private void Made(ScriptCall call)
    {
        if (!_session.Connected || Instance.Of(call.Result) is not { IsNone: false } made)
            return;
        if (_ourSpell > 0 || (!call.Self.IsNone && CombatSync.IsOursDeep(call.Self)))
            _ours.Add(made.Persist());
    }

    public void Tick()
    {
        if (!_session.Connected || !Gm.InGame)
        {
            _sent.Clear();
            _ours.Clear();
            return;
        }

        var current = new HashSet<int>();
        foreach (string rootName in Roots)
        {
            int root = Gm.AssetGetIndex(rootName);
            if (root < 0)
                continue;
            foreach (Instance source in Instances.All(root))
            {
                if (current.Count >= MaxEffects)
                    break;
                if (!source.Exists || !VisibleSprite(source))
                    continue;
                // On-unit effects belonging to another player's object already have their own locally received visual.
                if (rootName == "o_onUnitEffectSprite" && !source["ownerIsPlayer"].AsBool)
                    continue;
                // (An instance two of the roots here both reach - one family a child of another - is sent once.)
                if (current.Add(source["id"].AsInt))
                    Send(source);
            }
        }
        foreach (Instance source in _ours.ToList())
        {
            if (!source.Exists)
            {
                _ours.Remove(source);
                continue;
            }
            if (current.Count >= MaxEffects || !VisibleSprite(source))
                continue;
            if (current.Add(source["id"].AsInt))
                Send(source);
        }
        foreach (int ended in _sent.Except(current).ToArray())
            _session.Send(new EffectEndPacket(ended), delivery: DeliveryMethod.Sequenced);
        _sent.Clear();
        _sent.UnionWith(current);
    }

    // Effect's Step: a received end can be lost, so an echo also expires soon after its last update.
    internal void Step(Instance self)
    {
        int life = self["mp_life"].AsInt - 1;
        self["mp_life"] = life;
        if (life <= 0)
            self.Destroy();
    }

    public void Clear()
    {
        _sent.Clear();
        _ours.Clear();
        _ourSpell = 0;
        foreach (var echo in _remote.Values)
            if (echo.Exists)
                echo.Destroy();
        _remote.Clear();
    }

    private static bool VisibleSprite(Instance source)
    {
        int sprite = source["sprite_index"].AsInt;
        return source["visible"].AsBool && Draw.SpriteExists(sprite);
    }

    private void Send(Instance source)
    {
        // A spell's missile or cast flash is mostly its halo in the game's darkness: the light pass (o_shader_start's
        // Other_15) draws the "_lt" light sprite of everything scr_set_lt registered, at night - which a dungeon
        // always is. The flag says the source registered, so the echo joins the light pass there the same way.
        bool light = Game.CallBuiltin("variable_instance_exists", source, "sprite_index_lt").AsBool;
        _session.Send(new EffectPacket(source["id"].AsInt, source["sprite_index"].AsInt,
            (float)source["x"].AsReal, (float)source["y"].AsReal, source["depth"].AsInt,
            (float)source["image_xscale"].AsReal, (float)source["image_yscale"].AsReal,
            (float)source["image_angle"].AsReal, (float)source["image_index"].AsReal,
            (float)source["image_alpha"].AsReal, source["image_blend"].AsInt, light), delivery: DeliveryMethod.Sequenced);
        if (Diagnostics)
            _context.Log($"effect sent: {Describe(source)}");
    }

    // (Chasing a missing effect: run the game with STONEFORGEMP_EFFECT_DIAG=1 and every effect streamed, and every
    // echo made, is logged - what, which sprite, where. The log is the game's dotnet\bridge.log.)
    private static readonly bool Diagnostics = Environment.GetEnvironmentVariable("STONEFORGEMP_EFFECT_DIAG") == "1";

    private string Describe(Instance source)
    {
        int sprite = source["sprite_index"].AsInt;
        return $"{Gm.ObjectGetName(source["object_index"].AsInt)} #{source["id"].AsInt} sprite {Draw.SpriteName(sprite)}"
            + $" visible {source["visible"].AsBool} alpha {(float)source["image_alpha"].AsReal:0.00}"
            + $" at ({(float)source["x"].AsReal:0},{(float)source["y"].AsReal:0}) depth {source["depth"].AsInt}";
    }

    private void Receive(RemotePlayer from, EffectPacket r)
    {
        int id = r.InstanceId;
        int sprite = r.Sprite;
        float x = r.X, y = r.Y;
        int depth = r.Depth;
        float scaleX = r.ScaleX, scaleY = r.ScaleY, angle = r.Angle, frame = r.Frame, alpha = r.Alpha;
        int blend = r.Blend;
        var key = (from.Slot, id);
        // Effects belong to a room just like their player. Do not create (or leave) an echo in a different
        // place when one player goes through a door, changes an overworld cell, or changes dungeon floor.
        PlayerState? mine = OurPlayer.State();
        if (mine == null || from.State?.Place != mine.Place)
        {
            if (_remote.Remove(key, out var elsewhere) && elsewhere.Exists)
                elsewhere.Destroy();
            return;
        }
        if (!Draw.SpriteExists(sprite))
            return;
        bool fresh = !_remote.TryGetValue(key, out var echo) || !echo.Exists;
        int previousSprite = fresh ? -1 : echo["sprite_index"].AsInt;
        if (fresh)
        {
            if (_effect.Index < 0)
                return;
            echo = _effect.Create(x, y, depth).Persist();
            _remote[key] = echo;
            if (Diagnostics)
                _context.Log($"effect echo: slot {from.Slot} #{id} sprite {Draw.SpriteName(sprite)} at ({x:0},{y:0}) depth {depth}");
        }
        echo["x"] = x; echo["y"] = y; echo["depth"] = depth;
        echo["sprite_index"] = sprite;
        echo["image_xscale"] = scaleX; echo["image_yscale"] = scaleY;
        echo["image_angle"] = angle; echo["image_index"] = frame;
        echo["image_alpha"] = alpha; echo["image_blend"] = blend;
        echo["mp_life"] = RemoteLifetimeFrames;
        // The source was in its game's light pass (the flag): the halo - the sprite's "_lt" twin, or the sprite
        // itself where there's none - is what carries its look in the dark. Register the echo for our game's own
        // pass the same way (scr_set_lt), so the pass draws it here as it drew it there; again when the sprite
        // changes (the pass's light follows sprite_index_lt).
        if (r.Light && (fresh || previousSprite != sprite))
            Game.CallScript("scr_set_lt", echo, -1);
    }

    private void End(RemotePlayer from, EffectEndPacket r)
    {
        var key = (from.Slot, r.InstanceId);
        if (_remote.Remove(key, out var echo) && echo.Exists)
            echo.Destroy();
    }

    private void Forget(int slot)
    {
        foreach (var key in _remote.Keys.Where(key => key.Slot == slot).ToArray())
            if (_remote.Remove(key, out var echo) && echo.Exists)
                echo.Destroy();
    }
}
