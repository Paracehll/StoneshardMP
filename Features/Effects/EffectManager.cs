using System;
using System.Collections.Generic;
using System.Linq;
using StoneForge;
using StoneshardMP.Features.Players;
using StoneshardMP.Features.Combat;
using StoneshardMP.Net;

// The game's one-off animations - a spell's flash on its target (scr_animationCreate), a cast over the caster
// (scr_guiAnimation): hooked to know which our player's spells made.
[assembly: HookScript(nameof(Scripts.scr_animationCreate))]
[assembly: HookScript(nameof(Scripts.scr_guiAnimation))]
[assembly: HookScript(nameof(Scripts.scr_guiAnimation_ext))]
[assembly: HookScript(nameof(Scripts.scr_skill_create_impact))]
[assembly: HookScript(nameof(Scripts.scr_set_startcast))]

namespace StoneshardMP.Features.Effects;

// Streams the visible, sprite-only side of effects, and of projectiles in flight - an arrow or bolt (a shot's, or a
// missile spell's), a thrown net. The source objects stay entirely local: receiving games make an Effect (no parent,
// no game logic) and refresh its draw properties until it ends.
public sealed class EffectManager
{
    private const int MaxEffects = 128;
    private const int RemoteLifetimeFrames = 60;
    // (The game's ds_type_list.)
    private const int DsList = 2;
    // A spell drawn as a line, one sprite every BeamSpacing px from its caster to its target: no single sprite can stand
    // for it, so its two ends go instead and the receiving game lays its start, middle and end sprites out. A spell joins
    // the list with its object and its three sprites.
    private static readonly (string Object, string Start, string Mid, string End)[] LineDrawn =
    {
        ("o_melting_ray", "s_meltingray_start", "s_meltingray_mid", "s_meltingray_end"),
    };
    private const double BeamSpacing = 26, BeamYShift = 10;
    private const int MaxBeamSprites = 40;
    private static readonly string[] Roots =
    {
        // The charge a spell is held with (a fireball turning in the hand: o_startcast_loop, its sprite the spell's) and
        // Melting Ray's own: the cast it's released with and the blast at the end of the line. A client runs no units,
        // so it makes none of these. First, so a crowded frame can't leave them out.
        // (The burnt debris the blast leaves is streamed from the blast's own making, not by object name: the same
        // object burns at every campfire, and none of those are ours to send.)
        "o_startcast_loop", "o_startcast_loop_back", "o_melting_ray_birth", "o_melting_ray_impact",
        "c_hit_parent", "o_spells", "o_shell", "o_spellbirth_ext",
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
        // Give casts and impacts priority over ambient animations on a crowded screen.
        "o_simple_animation_object", "o_gui_animation", "c_buff_anim", "o_onUnitEffectSprite",
        // The Examine Surroundings skill's searching sweep (o_trap_search's alarm): made over its examiner in the
        // game whose skill it is alone, under no family the roots above reach - so it was never seen elsewhere. (Its
        // sound goes from SoundSync, hooked to the same alarm.)
        "o_search_effect",
        // The ancient troll's fight: the cracked ground its shockwave leaves (o_shockwave_tile - under no family
        // above), where its thrown rock will land (o_troll_rock_aoe_inducator), the shards of that rock's landing
        // (o_boulder_toss_part), and its roar (o_deafening_roar). The thrown rock itself is a shell, streamed above;
        // the shadow its Draw lays under it is streamed as an extra draw (ExtraDraws). Made in the game whose troll
        // acts alone - a follower's copy has its AI off - so nothing is drawn twice.
        "o_shockwave_tile", "o_troll_rock_aoe_inducator", "o_boulder_toss_part", "o_deafening_roar",
    };

    // A pass of an object's Draw besides its sprite - a shadow laid under it first. Streamed as an echo of its own,
    // with a part number keeping its wire id apart from the sprite's. Scale and alpha are factors of the source's,
    // and AngleFactor says whether it turns with it (0: a shadow stays flat).
    private readonly record struct ExtraDraw(string ObjectName, int Part, double X, double Y, double ScaleX,
        double ScaleY, double AngleFactor, double AlphaFactor, int Blend, int DepthOffset);
    private static readonly ExtraDraw[] ExtraDraws =
    {
        // o_troll_rock's shadow: its sprite again, half as tall, 13 px below, black at 0.3 of its alpha.
        new("o_troll_rock", 1, 0, 13, 1, 0.5, 0, 0.3, 0, 1),
        // o_particles_physical's (the shards of the rock's landing among them): 1 px down and right, black at 0.45
        // of their alpha, turning with them.
        new("o_boulder_toss_part", 1, 1, 1, 1, 1, 1, 0.45, 0, 1),
    };

    private readonly ModContext _context;
    private readonly Session _session;
    private readonly Effect _effect;
    private readonly Decal _decal;
    private readonly Func<bool> _inSharedWorld;
    private readonly EffectStream _stream;
    private readonly Dictionary<int, EffectOrder> _orders = new();
    private string? _place;
    private int _starts;
    // A creation and end can both arrive in one Poll. Leave a short flash on screen for one draw.
    private readonly HashSet<(int Slot, int Id)> _created = new(), _ending = new();
    // (sender slot, sender's instance ID) -> our harmless echo.
    private readonly Dictionary<(int Slot, int Id), Instance> _remote = new();
    // (sender slot, sender's instance ID) -> the sprites we lay along a beam, its start first and its end last.
    private readonly Dictionary<(int Slot, int Id), List<Instance>> _beams = new();
    // The game's own instance id isn't readable as a variable here (it comes back 0 for every instance), so each one
    // streamed gets a number of ours, kept for as long as it lives - one per part, an object drawn in more than one
    // pass (its sprite, a shadow) having a number for each.
    private readonly Dictionary<(Instance Source, int Part), int> _wireIds = new();
    private int _lastWireId;
    private int _pruneFrame;
    // The burnt debris a blast threw out, and whether a spell is making it (only then is that debris ours): the same
    // object burns at every campfire, and none of those are ours to send.
    // The burnt debris and craters spells leave: both fade a step at a time with the world's turns.
    private readonly HashSet<Instance> _blastDebris = new();
    private readonly HashSet<Instance> _craters = new();
    private int _inSpell;
    // (sender slot, id) -> the mark we show for it.
    private readonly Dictionary<(int Slot, int Id), Instance> _decalEchoes = new();

    private int WireIdOf(Instance source, int part = 0)
    {
        var key = (source.Persist(), part);
        if (_wireIds.TryGetValue(key, out int known))
            return known;
        int id = ++_lastWireId;
        _wireIds[key] = id;
        return id;
    }
    // One-offs made by our player, including Planar Exchange's flashes on its targets.
    // Their first frame goes at creation and they take priority in the next scan.
    private readonly HashSet<Instance> _ours = new();
    private int _ourSpell;

    public EffectManager(ModContext context, Session session, Func<bool> inSharedWorld)
    {
        _context = context;
        _session = session;
        _inSharedWorld = inSharedWorld;
        _stream = new EffectStream(session);
        _effect = new Effect(this);
        _decal = new Decal(this);
        context.Objects.Add(_effect);
        context.Objects.Add(_decal);
        session.On<EffectBatchPacket>(ReceiveBatch);
        session.PlayerLeft += player => Forget(player.Slot);
        Scripts.scr_animationCreate.After(context, Made);
        Scripts.scr_guiAnimation.After(context, Made);
        Scripts.scr_guiAnimation_ext.After(context, Made);
        Scripts.scr_skill_create_impact.After(context, Made);
        // Both targeted and area casts set their owner's id and final cast sprite
        // here. Other skills create a separate charge loop, handled below.
        Scripts.scr_set_startcast.After(context, call =>
        {
            if (!_session.Connected || _session.Players.Count == 0 || Handles.Kept(call.Self) is not { Exists: true } cast)
                return;
            int root = Gm.AssetGetIndex("o_spellbirth"), obj = cast.Get("object_index").AsInt;
            if (root >= 0 && (obj == root || Gm.ObjectIsAncestor(obj, root)) && CombatSync.IsOursDeep(cast))
                MadeNow(cast, priority: true);
        });
        // (Both are over in a few frames - the cast while it's aimed, the blast as it clears - so they go the moment
        // they're made, not on the next tick.)
        context.OnCode("gml_Object_o_melting_ray_birth_Create_0", after: (self, _) => MadeNow(self));
        context.OnCode("gml_Object_o_melting_ray_impact_Create_0", after: (self, _) => MadeNow(self));
        // At Create the charge has no sprite yet; user event 0 assigns both layers.
        context.OnCode("gml_Object_o_startcast_loop_Other_10", after: (self, _) => MadeNow(self));
        // A spell's marks are made by its impact, and each spell has its own. These are all of them; the same object
        // burning at a campfire is made by none of these, and isn't ours to send.
        foreach (string maker in new[]
        {
            "gml_Object_o_melting_ray_impact_Create_0", "gml_Object_o_explosion_impact_Create_0",
            "gml_Object_o_incineration_impact_Create_0", "gml_Object_o_flame_ring_impact_Step_0",
            "gml_Object_o_flame_wave_Other_10", "gml_Object_o_fire_barrage_Other_11",
            "gml_Object_o_burning_offering_Other_10", "gml_Object_o_undo_the_chains_impact_Step_0",
            "gml_Object_o_melting_ray_Other_11", "gml_Object_o_tempest_Other_11",
            "gml_Object_o_impulse_birth_Other_10", "gml_Object_o_bone_fires_birth_Other_10",
            "gml_Object_o_runic_explosion_impact_Step_0", "gml_Object_o_flame_ring_birth_Other_10",
            "gml_Object_o_incineration_birth_Other_10", "gml_Object_o_barrel_explosion_Step_0",
        })
        {
            context.OnCode(maker,
                before: (_, _) =>
                {
                    _inSpell++;
                    return false;
                },
                after: (_, _) =>
                {
                    _inSpell = Math.Max(0, _inSpell - 1);
                });
        }
        context.OnCode("gml_Object_o_burning_decails_Create_0", after: (self, _) =>
        {
            if (_inSpell > 0 && _session.Players.Count > 0 && !self.IsNone && self.Exists)
                _blastDebris.Add(self.Persist());
        });
        context.OnCode("gml_Object_o_explosion_hole_Create_0", after: (self, _) =>
        {
            if (_inSpell > 0 && _session.Players.Count > 0 && !self.IsNone && self.Exists)
                _craters.Add(self.Persist());
        });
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
        if (!_session.Connected || _session.Players.Count == 0 || Instance.Of(call.Result) is not { IsNone: false } made)
            return;
        if (_ourSpell > 0 || (!call.Self.IsNone && CombatSync.IsOursDeep(call.Self)))
            MadeNow(made, priority: true);
    }

    // One of the short-lived ones (cast, blast): sent as it's made, so a frame's gap can't miss it.
    private void MadeNow(Instance made, bool priority = false)
    {
        if (made.IsNone || !made.Exists || CurrentPlace() is not { } place)
            return;
        var source = made.Persist();
        if (priority)
            _ours.Add(source);
        if (_starts < MaxEffects && VisibleSprite(source))
            Capture(source, place);
    }

    private string? CurrentPlace()
    {
        string? place = _session.Connected && _session.Players.Count > 0 && Gm.InGame && !Rooms.IsChanging && _inSharedWorld()
            ? OurPlayer.Place : null;
        if (_place != place)
        {
            if (_place != null)
            {
                // End the previous place's effects for anyone who stayed behind.
                _stream.Flush(_place);
                Clear();
            }
            _place = place;
        }
        return place;
    }

    public void Tick()
    {
        if (CurrentPlace() is not { } place)
            return;
        foreach (var key in _ending)
        {
            if (_created.Contains(key))
                continue;
            _ending.Remove(key);
            Drop(key);
        }
        _created.Clear();

        // The script hooks tell us which one-offs came from our own skills. Scan
        // those first; a root below can include the very same instance or a child.
        foreach (Instance source in _ours)
        {
            if (!source.Exists)
                _ours.Remove(source);
            else if (_stream.Count < MaxEffects && VisibleSprite(source))
                Capture(source);
        }
        foreach (string rootName in Roots)
        {
            if (_stream.Count >= MaxEffects)
                break;
            int root = Gm.AssetGetIndex(rootName);
            if (root < 0)
                continue;
            foreach (Instance source in Instances.All(root))
            {
                if (_stream.Count >= MaxEffects)
                    break;
                if (!source.Exists || _ours.Contains(source) || !VisibleSprite(source))
                    continue;
                // On-unit effects belonging to another player's object already have their own locally received visual.
                if (rootName == "o_onUnitEffectSprite" && !source["ownerIsPlayer"].AsBool)
                    continue;
                Capture(source);
            }
        }
        foreach (Instance source in _blastDebris)
        {
            if (source.IsGone)
            {
                _blastDebris.Remove(source);
                continue;
            }
            if (_stream.Count >= MaxEffects)
                continue;
            // (Readable even off screen: the game culls what's out of view, and a mark left there is still there.)
            Awake(source, () => { if (VisibleSprite(source)) CaptureDecal(source); });
        }
        foreach (Instance source in _craters)
        {
            if (source.IsGone)
            {
                _craters.Remove(source);
                continue;
            }
            if (_stream.Count >= MaxEffects)
                continue;
            Awake(source, () => { if (VisibleSprite(source)) Capture(source); });
        }
        _stream.Flush(place);
        _starts = 0;
        // (An instance that's gone keeps no number: they're only handed out while it lives.)
        if (++_pruneFrame >= 300)
        {
            _pruneFrame = 0;
            foreach (var gone in _wireIds.Keys.Where(key => key.Source.IsGone).ToList())
                _wireIds.Remove(gone);
            // An echo can time out locally while the sender is paused or loading.
            foreach (var (key, echo) in _remote)
                if (echo.IsGone)
                    _remote.Remove(key);
            foreach (var (key, echo) in _decalEchoes)
                if (echo.IsGone)
                    _decalEchoes.Remove(key);
            foreach (var (key, beam) in _beams)
                if (beam.All(echo => echo.IsGone))
                    _beams.Remove(key);
        }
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
        _place = null;
        _starts = 0;
        _stream.Clear();
        _wireIds.Clear();
        _created.Clear();
        _ending.Clear();
        _ours.Clear();
        _ourSpell = 0;
        foreach (var echo in _remote.Values)
            if (!echo.IsGone)
                echo.Destroy();
        _remote.Clear();
        foreach (var key in _beams.Keys.ToArray())
            DropBeam(key);
        _blastDebris.Clear();
        _craters.Clear();
        foreach (var key in _decalEchoes.Keys.ToArray())
            DropDecal(key);
        _inSpell = 0;
    }

    private static bool VisibleSprite(Instance source)
    {
        int sprite = source["sprite_index"].AsInt;
        return source["visible"].AsBool && Draw.SpriteExists(sprite);
    }

    // Reads an instance the game has culled (off screen): activated just long enough, then put back.
    private static void Awake(Instance item, Action action)
    {
        bool culled = item.IsCulled;
        if (culled)
            Game.CallBuiltin("instance_activate_object", item);
        try
        {
            if (item.Exists)
                action();
        }
        finally
        {
            if (culled && item.Exists)
                Game.CallBuiltin("instance_deactivate_object", item);
        }
    }

    // An echo's place in the game's light pass - the "_lt" sprite the pass (o_shader_start's Other_15) draws of it at
    // night, which a dungeon always is - given the way scr_set_lt gives it: the defaults the pass reads off every
    // entry, the sprite's "_lt" twin (or the sprite itself where there's none), the offset the halo is drawn at, and
    // the echo in the pass's list - out first, so a sprite change re-registers. The game's own scr_set_lt is not
    // called on the echo: it runs as a with() over every o_shader_start and reads their list and the sprite's name
    // with no check, and an echo whose id the pass still holds from before - or a room's passing over its own
    // controller, Clean Up having destroyed the list before the instance leaves - reads what's gone (the crash at a
    // small offset). Here every step is one that can't: a controller or a list that isn't there leaves the echo
    // unlit, not the game down.
    internal static void SetLight(Instance echo, int sprite)
    {
        if (echo.IsGone || !Draw.SpriteExists(sprite))
            return;
        GmValue list = LightList();
        if (list.IsUndefined)
            return;
        // (The defaults scr_set_lt gives an echo that has none - the pass reads all four off every entry.)
        if (echo.Get("event_lt").IsUndefined)
            echo["event_lt"] = -1;
        if (echo.Get("multiplier_lt").IsUndefined)
            echo["multiplier_lt"] = 0;
        if (echo.Get("alpha_multiplier_lt").IsUndefined)
            echo["alpha_multiplier_lt"] = 1;
        if (echo.Get("sprite_index_lt").IsUndefined)
            echo["sprite_index_lt"] = 9502;
        // (Out of the list first - scr_set_lt removes before it derives - then in again with the new light.)
        DropLight(list, echo);
        // (The twin by its name, as the game's own name lookups go: asset_get_index - sprite_get_index is not one
        // this engine has, and a call to a built-in it doesn't throws on every lit echo. None by that name: the
        // sprite itself is its light, as scr_set_lt gives it.)
        int light = Gm.AssetGetIndex(Draw.SpriteName(sprite) + "_lt");
        if (light < 0)
            light = sprite;
        if (!Draw.SpriteExists(light) || light == 9502)
            return;
        if (echo.Get("sprite_index_lt").AsInt != light)
        {
            echo["sprite_index_lt"] = light;
            Game.CallBuiltin("sprite_set_offset", light,
                Game.CallBuiltin("sprite_get_xoffset", sprite).AsReal,
                Game.CallBuiltin("sprite_get_yoffset", sprite).AsReal);
        }
        if (Game.CallBuiltin("ds_list_find_index", list, echo).AsInt < 0)
            Game.CallBuiltin("ds_list_add", list, echo);
    }

    // An echo out of the light pass's list, as it's destroyed (scr_lightListRemove's own walk): its id left there
    // would be read by the pass - one the game reuses keeps the entry alive for an instance that's gone (the
    // pass's own sweep keeps a listed id the culling controller still holds), and reads it at a small offset. The
    // game's own light users are never destroyed by the mod, so nothing else takes their ids out; an echo's must.
    internal static void DropLight(Instance echo)
    {
        // (Asked in the Destroy event, where the game already counts the echo gone and its variables read as
        // none - so this can't ask whether it was lit. Taking an id out of a list it isn't in finds nothing.)
        if (echo.Id < 0)
            return;
        GmValue list = LightList();
        if (!list.IsUndefined)
            DropLight(list, echo);
    }

    // The light pass's list - o_shader_start's lightMaterialList, the first controller's that's there and still a
    // list. None if no controller can take an entry (no pass in this room, or one a room is passing over).
    private static GmValue LightList()
    {
        int shader = Gm.AssetGetIndex("o_shader_start");
        int count = shader < 0 ? 0 : Game.CallBuiltin("instance_number", shader).AsInt;
        for (int i = 0; i < count; i++)
        {
            Instance pass = Game.CallBuiltin("instance_find", shader, i).AsInstance;
            if (pass.IsNone)
                continue;
            GmValue list = pass.Get("lightMaterialList");
            if (!list.IsUndefined && Game.CallBuiltin("ds_exists", list, DsList).AsBool)
                return list;
        }
        return default;
    }

    // An id out of the pass's list (scr_lightListRemove's own walk).
    private static void DropLight(GmValue list, Instance echo)
    {
        int at = Game.CallBuiltin("ds_list_find_index", list, echo).AsInt;
        if (at >= 0)
            Game.CallBuiltin("ds_list_delete", list, at);
    }

    // A source may be found under more than one ancestor. Sample it only once,
    // keeping separate identities for any additional passes of its Draw event.
    private void Capture(Instance source, string? startNow = null)
    {
        int id = WireIdOf(source);
        if (_stream.Contains(id))
            return;
        string name = Gm.ObjectGetName(source["object_index"].AsInt);
        foreach (var line in LineDrawn)
        {
            if (line.Object != name)
                continue;
            CaptureBeam(source, id, line.Start, line.Mid, line.End);
            return;
        }
        double x = source["x"].AsReal, y = source["y"].AsReal;
        // Match the original Draw events, including an impact's directional offset
        // and skill overlays that stay opaque while their light fades.
        double length = name == "o_spellimpact" ? source["len"].AsReal : 0;
        if (length != 0)
        {
            double angle = source["angle"].AsReal * Math.PI / 180;
            x -= length * Math.Cos(angle);
            y += length * Math.Sin(angle);
        }
        float alpha = name == "o_gui_animation" && !source["draw_with_alpha"].AsBool
            ? 1 : (float)source["image_alpha"].AsReal;
        // A spell's missile or cast flash is mostly its halo in the game's darkness: the light pass (o_shader_start's
        // Other_15) draws the "_lt" light sprite of everything scr_set_lt registered, at night - which a dungeon
        // always is. The flag says the source registered, so the echo joins the light pass there the same way.
        bool light = Game.CallBuiltin("variable_instance_exists", source, "sprite_index_lt").AsBool;
        var sprite = new EffectPacket(id, source["sprite_index"].AsInt,
            (float)x, (float)y, source["depth"].AsInt,
            (float)source["image_xscale"].AsReal, (float)source["image_yscale"].AsReal,
            (float)source["image_angle"].AsReal, (float)source["image_index"].AsReal,
            (float)source["image_speed"].AsReal, alpha, source["image_blend"].AsInt, light);
        if (startNow != null)
        {
            if (_stream.Start(startNow, sprite))
                _starts++;
        }
        else
            _stream.Add(sprite);
        if (Diagnostics)
            _context.Log($"effect sampled: {Describe(source)}");
        foreach (ExtraDraw extra in ExtraDraws)
        {
            if (extra.ObjectName != name || _stream.Count >= MaxEffects)
                continue;
            _stream.Add(sprite with
            {
                InstanceId = WireIdOf(source, extra.Part),
                X = sprite.X + (float)extra.X, Y = sprite.Y + (float)extra.Y,
                Depth = sprite.Depth + extra.DepthOffset,
                ScaleX = sprite.ScaleX * (float)extra.ScaleX, ScaleY = sprite.ScaleY * (float)extra.ScaleY,
                Angle = sprite.Angle * (float)extra.AngleFactor, Alpha = sprite.Alpha * (float)extra.AlphaFactor,
                Blend = extra.Blend, Light = false,
            });
        }
    }

    // (Chasing a missing effect: run the game with STONEFORGEMP_EFFECT_DIAG=1 and every effect streamed, and every
    // echo made, is logged - what, which sprite, where. The log is the game's dotnet\bridge.log.)
    private static readonly bool Diagnostics = Environment.GetEnvironmentVariable("STONEFORGEMP_EFFECT_DIAG") == "1";

    private string Describe(Instance source)
    {
        int sprite = source["sprite_index"].AsInt;
        return $"{Gm.ObjectGetName(source["object_index"].AsInt)} #{WireIdOf(source)} sprite {Draw.SpriteName(sprite)}"
            + $" visible {source["visible"].AsBool} alpha {(float)source["image_alpha"].AsReal:0.00}"
            + $" at ({(float)source["x"].AsReal:0},{(float)source["y"].AsReal:0}) depth {source["depth"].AsInt}";
    }

    // A burnt mark a spell left: the quarter of its 2x2 sprite it draws (xx, yy), its frame and how far its fade has
    // got.
    private void CaptureDecal(Instance source)
    {
        _stream.Add(new DecalPacket(WireIdOf(source), source["sprite_index"].AsInt,
            (float)source["x"].AsReal, (float)source["y"].AsReal, source["depth"].AsInt,
            (float)source["xx"].AsReal, (float)source["yy"].AsReal,
            (float)source["image_index"].AsReal, (float)source["image_alpha"].AsReal));
    }

    private void ReceiveDecal(RemotePlayer from, DecalPacket r)
    {
        var key = (from.Slot, r.InstanceId);
        if (!Draw.SpriteExists(r.Sprite))
            return;
        if (!_decalEchoes.TryGetValue(key, out var echo) || echo.IsGone)
        {
            if (_decal.Index < 0)
                return;
            echo = _decal.Create(r.X, r.Y, r.Depth).Persist();
            _decalEchoes[key] = echo;
        }
        Awake(echo, () =>
        {
            echo["x"] = r.X; echo["y"] = r.Y; echo["depth"] = r.Depth;
            echo["sprite_index"] = r.Sprite;
            echo["mp_xx"] = r.XX; echo["mp_yy"] = r.YY;
            echo["image_index"] = r.Frame; echo["image_alpha"] = r.Alpha;
            echo["mp_life"] = RemoteLifetimeFrames;
        });
    }

    private void DropDecal((int Slot, int Id) key)
    {
        if (!_decalEchoes.Remove(key, out var echo))
            return;
        // (Not Exists: an echo off screen is culled, and still there to be destroyed.)
        if (!echo.IsGone)
            echo.Destroy();
    }

    private void CaptureBeam(Instance source, int id, string startName, string midName, string endName)
    {
        Instance owner = Handles.Owner(source["owner"]);
        Instance target = Handles.Owner(source["target"]);
        if (owner.IsNone || target.IsNone || !owner.Exists || !target.Exists)
            return;
        int start = Gm.AssetGetIndex(startName), mid = Gm.AssetGetIndex(midName), end = Gm.AssetGetIndex(endName);
        if (start < 0 || mid < 0 || end < 0)
            return;
        _stream.Add(new BeamPacket(id, start, mid, end,
            (float)owner["x"].AsReal, (float)(owner["y"].AsReal - BeamYShift),
            (float)target["x"].AsReal, (float)target["y"].AsReal,
            source["depth"].AsInt, (float)source["image_index"].AsReal,
            (float)source["image_alpha"].AsReal, source["image_blend"].AsInt));
    }

    private void ReceiveBeam(RemotePlayer from, BeamPacket r)
    {
        var key = (from.Slot, r.InstanceId);
        if (!Draw.SpriteExists(r.StartSprite) || !Draw.SpriteExists(r.MidSprite) || !Draw.SpriteExists(r.EndSprite))
            return;
        double dx = r.X2 - r.X1, dy = r.Y2 - r.Y1;
        double length = Math.Sqrt(dx * dx + dy * dy);
        if (length < 1)
            length = 1;
        double angle = -Math.Atan2(dy, dx) * 180 / Math.PI;   // (point_direction's: counter-clockwise)
        // (Its own loop: start at the caster, one middle sprite every 26 px up to the distance, end where they stop.)
        int middles = Math.Min(MaxBeamSprites, Math.Max(0, (int)Math.Ceiling(length / BeamSpacing) - 1));
        double stepX = dx / length * BeamSpacing, stepY = dy / length * BeamSpacing;
        var wanted = new List<(int Sprite, double X, double Y)>(middles + 2)
        {
            (r.StartSprite, r.X1, r.Y1),
        };
        for (int i = 1; i <= middles; i++)
            wanted.Add((r.MidSprite, r.X1 + stepX * i, r.Y1 + stepY * i));
        // (Its own loop stops at the first i that isn't below the distance, and the end sprite goes at that i - 1:
        // the same place as the last middle sprite, not at the distance itself.)
        double endAt = middles;
        wanted.Add((r.EndSprite, r.X1 + stepX * endAt, r.Y1 + stepY * endAt));
        if (_effect.Index < 0)
            return;
        if (!_beams.TryGetValue(key, out var echoes))
        {
            echoes = new List<Instance>(wanted.Count);
            _beams[key] = echoes;
            _created.Add(key);
        }
        while (echoes.Count > wanted.Count)
        {
            Instance gone = echoes[^1];
            echoes.RemoveAt(echoes.Count - 1);
            if (!gone.IsGone)
                gone.Destroy();
        }
        while (echoes.Count < wanted.Count)
            echoes.Add(_effect.Create(0, 0, r.Depth).Persist());
        for (int i = 0; i < wanted.Count; i++)
        {
            // (One that expired on its own - no beam packet for a while - is made again.)
            if (!echoes[i].Exists)
            {
                if (echoes[i].IsCulled)
                    echoes[i].Destroy();
                echoes[i] = _effect.Create(0, 0, r.Depth).Persist();
            }
            Instance echo = echoes[i];
            echo["x"] = wanted[i].X; echo["y"] = wanted[i].Y;
            // (The game draws its start, middles and end in one go, in that order, so the end is the one on top: at
            // one depth of ours they'd be ordered by instance, which puts the ray over it.)
            echo["depth"] = i == wanted.Count - 1 ? r.Depth - 1 : r.Depth;
            echo["sprite_index"] = wanted[i].Sprite;
            echo["image_xscale"] = 1.0; echo["image_yscale"] = 1.0;
            echo["image_angle"] = angle; echo["image_index"] = r.Frame;
            echo["image_alpha"] = r.Alpha; echo["image_blend"] = r.Blend;
            echo["mp_life"] = RemoteLifetimeFrames;
        }
    }

    private void DropBeam((int Slot, int Id) key)
    {
        if (!_beams.Remove(key, out var echoes))
            return;
        foreach (Instance echo in echoes)
            if (!echo.IsGone)
                echo.Destroy();
    }

    private void ReceiveBatch(RemotePlayer from, EffectBatchPacket packet)
    {
        // Check the place at the time of the cast. Player state travels separately
        // and can still describe the room the caster just left.
        if (CurrentPlace() != packet.Place)
            return;
        if (!_orders.TryGetValue(from.Slot, out var order))
            _orders[from.Slot] = order = new EffectOrder();
        foreach (var update in packet.Updates)
        {
            if (!order.Accept(update.InstanceId, packet.Sequence))
                continue;
            var key = (from.Slot, update.InstanceId);
            _ending.Remove(key);
            switch (update)
            {
                case EffectPacket sprite: Receive(from, sprite); break;
                case BeamPacket beam: ReceiveBeam(from, beam); break;
                case DecalPacket decal: ReceiveDecal(from, decal); break;
                case EffectEndPacket:
                    if (_created.Contains(key))
                        _ending.Add(key);
                    else
                        Drop(key);
                    break;
            }
        }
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
        if (!Draw.SpriteExists(sprite) || !float.IsFinite(r.Speed))
            return;
        bool fresh = !_remote.TryGetValue(key, out var echo) || !echo.Exists;
        int previousSprite = fresh ? -1 : echo["sprite_index"].AsInt;
        if (fresh)
        {
            if (_effect.Index < 0)
                return;
            if (echo.IsCulled)
                echo.Destroy();
            echo = _effect.Create(x, y, depth).Persist();
            _remote[key] = echo;
            _created.Add(key);
            if (Diagnostics)
                _context.Log($"effect echo: slot {from.Slot} #{id} sprite {Draw.SpriteName(sprite)} at ({x:0},{y:0}) depth {depth}");
        }
        echo["x"] = x; echo["y"] = y; echo["depth"] = depth;
        echo["sprite_index"] = sprite;
        echo["image_xscale"] = scaleX; echo["image_yscale"] = scaleY;
        echo["image_angle"] = angle; echo["image_index"] = frame;
        echo["image_speed"] = r.Speed;
        echo["image_alpha"] = alpha; echo["image_blend"] = blend;
        echo["mp_life"] = RemoteLifetimeFrames;
        // The source was in its game's light pass (the flag): the halo - the sprite's "_lt" twin, or the sprite
        // itself where there's none - is what carries its look in the dark. Register the echo for our game's own
        // pass the way scr_set_lt would (SetLight), so the pass draws it here as it drew it there; again when the
        // sprite changes (the pass's light follows sprite_index_lt).
        if (r.Light && (fresh || previousSprite != sprite || echo.Get("sprite_index_lt").IsUndefined))
            SetLight(echo, sprite);
    }

    private void Drop((int Slot, int Id) key)
    {
        if (_remote.Remove(key, out var echo) && !echo.IsGone)
            echo.Destroy();
        DropBeam(key);
        DropDecal(key);
    }

    private void Forget(int slot)
    {
        _orders.Remove(slot);
        _created.RemoveWhere(key => key.Slot == slot);
        _ending.RemoveWhere(key => key.Slot == slot);
        foreach (var key in _remote.Keys.Where(key => key.Slot == slot).ToArray())
            Drop(key);
        foreach (var key in _beams.Keys.Where(key => key.Slot == slot).ToArray())
            DropBeam(key);
        foreach (var key in _decalEchoes.Keys.Where(key => key.Slot == slot).ToArray())
            DropDecal(key);
    }
}

