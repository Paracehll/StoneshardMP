using System;
using System.Collections.Generic;
using System.Linq;
using System.Text.Json.Nodes;
using StoneForge;
using StoneshardMP.Features.Players;
using StoneshardMP.Features.World;
using StoneshardMP.Net;

namespace StoneshardMP.Features.Party;

// Party frames: one per other player, down the right edge of the screen, in the game's own look - its tooltip frame,
// the HUD's health and energy bars and digits, their character's head as the portrait - with their name, level and
// status effects, and a compass needle pointing at them:
// - same place: straight at them, with how many moves away;
// - another world-map area: towards it, with how many areas away ("3a");
// - the same area but another room or dungeon floor: no needle - "in", or the floor they're on ("F2").
// A name in red: enemies are after them. A frame pulsing red: their health is low. Greyed: out cold, dead, or not in
// the world yet; "no word" when their state's stopped coming. Hovering one: their level, combat and ping.
// Right-clicking one opens its menu (PartyFrameMenu): Delete clears a player with no word from them from the game
// (a kick from the host, a forgetting here from a client - the host's own frame excepted), and for one in the world
// only takes their instance here out, to be made again from their next state.
// StoneForge UI on the HUD layer (ModUI.Hud): under the game's windows (inventory, map, dialogue), hidden with its HUD.
// A tab at the screen edge slides them away and back (remembered); the mod's settings turn them off. Each game sends
// the others what the frames need beyond its state (PartyPacket) when it changes.
// (Legacy: scr_mp_party_draw, scr_mp_send_party, o_mp_party_panel, o_mp_party_tab.)
public sealed class PartyFrames
{
    // Layout, in the UI's units.
    internal const double FrameWidth = 160, FrameHeight = 42, Gap = 4, RightMargin = 22, Top = 64;
    internal const double TabWidth = 14, TabHeight = 20;
    internal const double ClockHeight = 20;
    // (How far the frames slide away: their width, the margin, and their status icons to their left - the row of
    // up to MaxEffects of them, the last one's far edge a couple past its centre.)
    private const double Travel = FrameWidth + RightMargin + 9 + (MaxEffects - 1) * 15 + 10;
    private const int MaxEffects = 12;
    private static readonly TimeSpan SendEvery = TimeSpan.FromSeconds(0.5);
    private static readonly TimeSpan Heartbeat = TimeSpan.FromSeconds(3);

    private readonly ModContext _context;
    private PlayerLight _lightSent;
    private readonly Session _session;
    private readonly PlayerManager _players;
    private readonly MpSettings _settings;
    private readonly Func<bool> _inSharedWorld;
    private readonly ModLocalization _texts;
    private readonly PartyTab _tab;
    private readonly PartyFrameMenu _menu;
    private bool _menuOpen;
    private readonly ClockLabel _clock;
    // The day's progress as the tooltip last said it (a change is what's worth another string).
    private int _progress = -1;
    private long _dayTurns = -1;
    private readonly Dictionary<int, PartyFrame> _frames = new();
    // The cooldown icons' instances, by player slot and skill name (SyncCooldownIcons): the inspection card's
    // own skill icons for that player (owner their stand-in), kept invisible off-screen - PartyFrame draws the
    // row under the frame's status effects itself and reads them for its hover's text (their evaluated name
    // and description).
    private readonly Dictionary<int, Dictionary<string, CooldownIcon>> _cooldownIcons = new();
    // A cooldown icon and the turns left last put in it (SyncCooldownIcons writes a changed count only).
    private sealed class CooldownIcon
    {
        public required Instance Icon;
        public float Kd = -1;
    }
    private readonly UIScreen _screen;
    // 0: shown, 1: slid off the right edge.
    private double _slide;
    private string _sent = "";
    private DateTime _nextSend, _sentAt;

    public PartyFrames(ModContext context, Session session, PlayerManager players, MpSettings settings, Func<bool> inSharedWorld)
    {
        _context = context;
        _session = session;
        _players = players;
        _settings = settings;
        _inSharedWorld = inSharedWorld;
        _texts = context.Localization;
        // (A screen of the mod's own where the game's HUD is - the game's one asks scr_is_cutscene every
        // frame, and its compiled body's variable read faulted in the engine once: crash #4; HudShowing
        // reads the same marks through guarded builtins.)
        _screen = context.UI.When(CutsceneGuard.HudShowing, UILayer.Hud);
        _tab = _screen.Add(new PartyTab(this, context.Localization) { Visible = false });
        _menu = new PartyFrameMenu(context.Localization, Delete, CloseMenu);
        _clock = _screen.Add(new ClockLabel(() => _settings.PartyScale.Value) { Visible = false });
        session.On<PartyPacket>((from, packet) => from.Party = PartyInfo.Parse(packet.Values));
        // (A newcomer gets ours at once.)
        session.PlayerJoined += _ => _sent = "";
    }

    /// <summary>Whether they're slid away (the tab's arrow).</summary>
    internal bool Hidden => _settings.PartyHidden.Value;

    // Every frame.
    public void Tick()
    {
        bool inGame = Gm.InGame && _inSharedWorld() && _session.Mode != Session.SessionMode.Idle;
        if (inGame)
            SendOurs();
        bool show = inGame && _settings.PartyFrames.Value && _session.Players.Count > 0;
        double target = Hidden ? 1 : 0;
        _slide += (target - _slide) * 0.25;
        if (Math.Abs(_slide - target) < 0.01)
            _slide = target;
        Layout(show, inGame && _settings.ShowClock.Value);
        Menu(show && !Hidden);
        TellClock();
    }

    public void Clear()
    {
        CloseMenu();
        Layout(false, false);
        _sent = "";
    }

    internal void Toggle()
    {
        _settings.PartyHidden.Value = !_settings.PartyHidden.Value;
        Gm.AudioPlaySound(Sound.snd_checkbox_on, 4);
    }

    // ---- a frame's right-click menu: Delete (PartyFrameMenu) ----

    // A right-click on their frame (PartyFrame): their menu at the mouse - on the same frame again, shut.
    private void OpenMenu(RemotePlayer player)
    {
        if (_menuOpen && _menu.Player == player)
        {
            CloseMenu();
            return;
        }
        _menu.ShowFor(player, HoverFor(player));
        _menu.X = Math.Clamp(Mouse.X, 0, Math.Max(0, Draw.Width - _menu.Width));
        _menu.Y = Math.Clamp(Mouse.Y, 0, Math.Max(0, Draw.Height - _menu.Height));
        UIElement owner = _tab;
        if (_frames.TryGetValue(player.Slot, out var frame))
            owner = frame;
        _screen.ShowOverlay(_menu, owner);
        _menuOpen = true;
    }

    private void CloseMenu()
    {
        if (!_menuOpen)
            return;
        _menuOpen = false;
        _menu.ClearPlayer();
        _screen.HideOverlay(_menu);
    }

    // While it's open (Menu, each frame): gone player or frames - shut; else what Delete would do now, asked again
    // (a state may have come in, or gone quiet, since it opened).
    private void Menu(bool show)
    {
        if (!_menuOpen)
            return;
        if (!show || _menu.Player is not { } player || !_session.Players.Contains(player))
            CloseMenu();
        else
            _menu.ShowFor(player, HoverFor(player));
    }

    // Delete: a player with no word from them cleared from the game; one in the world only their instance here.
    private void Delete(RemotePlayer player)
    {
        if (CanClearFromSession(player))
        {
            // (The host's is a kick - for everyone, the slot freed, them told; a client's is theirs alone (the host
            // still has them, and rejoining brings them back), and a kick that found no peer is a stale entry here.)
            if (_session.Mode != Session.SessionMode.Host || !_session.Kick(player.Slot))
                _session.ForgetPlayer(player.Slot);
            _context.Log($"Cleared {player.Name} from the game (their party frame's Delete)");
        }
        else
        {
            _players.ClearInstance(player.Slot);
            _context.Log($"Cleared {player.Name}'s instance here (their party frame's Delete) - made again from their next state");
        }
        CloseMenu();
    }

    // Whether Delete clears them from the game here, or only their instance: no word from them - no state at all, or
    // none for as long as their frame greys out "no word" (PartyFrame.QuietMs) - is a ghost to clear; one in the world
    // keeps their place here. The host's own frame on a client is never cleared that way: every packet in the game
    // comes from them, and forgetting them here would drop them all.
    private bool CanClearFromSession(RemotePlayer player)
        => !(_session.Mode == Session.SessionMode.Client && player.Slot == 0)
            && (player.State == null || Environment.TickCount64 - player.StateAt > PartyFrame.QuietMs);

    // What Delete would do, as its hint (the menu's, asked as it stands).
    private string HoverFor(RemotePlayer player)
    {
        if (!CanClearFromSession(player))
            return _texts.Get("party.frame.delete.instanceHover", player.Name);
        return _texts.Get(_session.Mode == Session.SessionMode.Host
            ? "party.frame.delete.kickHover" : "party.frame.delete.hover", player.Name);
    }

    // A frame for each of the others (in slot order), slid as far as the tab says; none while they're not shown.
    // The day's clock rides over them (or where they'd be): shown while it's asked for, slid with them.
    private void Layout(bool show, bool clock)
    {
        var players = show ? _session.Players.OrderBy(p => p.Slot).ToList() : new List<RemotePlayer>();
        foreach (int slot in _frames.Keys.Where(slot => players.All(p => p.Slot != slot)).ToList())
        {
            _frames[slot].ClearHover();
            _screen.Remove(_frames[slot]);
            _frames.Remove(slot);
        }
        // Where the frames sit: the screen's right edge, from the top, as the offsets have it (negative left / up),
        // each frame scaled (its hover box with it, and the stack's step, and how far sliding away takes them).
        double scale = _settings.PartyScale.Value;
        double x = Draw.Width - FrameWidth * scale - RightMargin + Math.Round(_slide * Travel * scale)
            + _settings.PartyOffsetX.Value;
        double y = Top + _settings.PartyOffsetY.Value;
        var seen = new HashSet<int>();
        foreach (var player in players)
        {
            if (!_frames.TryGetValue(player.Slot, out var frame) || frame.Player != player)
            {
                if (frame != null)
                {
                    frame.ClearHover();
                    _screen.Remove(frame);
                }
                _frames[player.Slot] = frame = _screen.Add(new PartyFrame(player, _context.Localization,
                    () => _settings.PartyScale.Value, () => _settings.ShowPlayerStatusEffects.Value,
                    () => _settings.ShowPlayerSkillCooldowns.Value, name => IconFor(player.Slot, name), OpenMenu));
            }
            frame.Width = FrameWidth * scale;
            frame.Height = FrameHeight * scale;
            frame.X = x;
            frame.Y = y;
            frame.Visible = _slide < 1;
            seen.Add(player.Slot);
            SyncCooldownIcons(player);
            y += (FrameHeight + Gap) * scale;
        }
        foreach (int slot in _cooldownIcons.Keys.Where(slot => !seen.Contains(slot)).ToList())
            DestroyCooldownIcons(slot);
        // (Slid away, the frames' updates stop: a skill hover left over an icon would stay - taken here.)
        if (_slide >= 1)
            foreach (var frame in _frames.Values)
                frame.ClearHover();
        _tab.Visible = show;
        _tab.X = Draw.Width - 6 - TabWidth + _settings.PartyOffsetX.Value;
        _tab.Y = Top + _settings.PartyOffsetY.Value + (FrameHeight * scale - TabHeight) / 2;
        // The clock, a frame's width of its own over the stack's first frame (or where it would be).
        _clock.Visible = clock && _slide < 1;
        _clock.X = x;
        _clock.Y = Top + _settings.PartyOffsetY.Value - ClockHeight * scale - 4;
        _clock.Width = FrameWidth * scale;
        _clock.Height = ClockHeight * scale;
    }

    // ---- a player's cooling skills, as icons under their frame's status effects ----

    // Their cooling skills' icon instances, made to match theirs as the packet has them now: a skill on cooldown
    // gets the inspection card's own icon for it (made as the card makes one - scr_guiCreateInteractive on the
    // icon object, owned by their stand-in, an enemy skill, open - with the turns left in its own entry), a skill
    // ready again loses it, and none are made with the setting off, the frames off, or no stand-in of theirs
    // here to own them. Kept invisible off-screen: PartyFrame draws the row (aligned to its status effects) and
    // reads them for the hover's text - their own evaluated name and description.
    private void SyncCooldownIcons(RemotePlayer player)
    {
        if (!_settings.ShowPlayerSkillCooldowns.Value || player.Skills is not { } sent)
        {
            DestroyCooldownIcons(player.Slot);
            return;
        }
        Instance standin = _players.UnitOf(player.Slot);
        if (standin.IsNone)
        {
            DestroyCooldownIcons(player.Slot);
            return;
        }
        if (!_cooldownIcons.TryGetValue(player.Slot, out var icons))
            _cooldownIcons[player.Slot] = icons = new Dictionary<string, CooldownIcon>();
        var cooling = new HashSet<string>();
        foreach (var (name, kd) in sent.Actives)
        {
            if (kd <= 0)
                continue;
            cooling.Add(name);
            if (!icons.TryGetValue(name, out var rec) || rec.Icon.IsNone || !rec.Icon.Exists
                || !Instance.Of(rec.Icon.Get("owner")).Persist().Equals(standin.Persist()))
            {
                if (rec is { Icon.Exists: true })
                    rec.Icon.Destroy(runDestroyEvent: false);
                Instance created = CreateCooldownIcon(standin, name, kd);
                if (created.IsNone)
                    continue;
                icons[name] = rec = new CooldownIcon { Icon = created, Kd = kd };
            }
            else if (rec.Kd != kd)
            {
                if (rec.Icon.Get("map_skills").AsDsMap is { } map && map.GetMap(name) is { } entry)
                    entry["KD"] = kd;
                rec.Kd = kd;
            }
        }
        foreach (string stale in icons.Keys.Where(name => !cooling.Contains(name)).ToList())
        {
            if (icons[stale].Icon.Exists)
                icons[stale].Icon.Destroy(runDestroyEvent: false);
            icons.Remove(stale);
        }
    }

    // One cooling skill's icon, as the inspection card makes them (o_exploreRender's refresh): the icon object
    // created interactive under the visible base, owned by the stand-in, an enemy skill, open and in focus - then
    // its user event 1 (the card's own next step). Its cooldown goes in its own skill-map entry (the card's icons
    // share the unit's entry; ours read the packet's count, whatever the card shows). None if there's no such
    // icon object, or it isn't interactive (the card would stop the game on either).
    private static Instance CreateCooldownIcon(Instance standin, string name, float kd)
    {
        int obj = Gm.AssetGetIndex("o_skill_" + name.ToLowerInvariant() + "_ico");
        int interactive = Gm.AssetGetIndex("o_guiInteractive");
        if (obj < 0 || (interactive >= 0 && !Gm.ObjectIsAncestor(obj, interactive)))
            return default;
        Instance icon;
        try
        {
            icon = Game.CallScript("scr_guiCreateInteractive", default, Game.Global["guiBaseContainerVisible"], obj, 0, 0, 0).AsInstance;
        }
        catch (GameCallException) { return default; }
        if (icon.IsNone || !icon.Exists)
            return default;
        icon = icon.Persist();
        // (Invisible, and off the screen all the same: nothing of it draws - PartyFrame draws the row - and its
        // text is all that's wanted of it. The visible base lays its children out from its own origin; this one
        // is put a screen away.)
        try { Game.CallScript("scr_guiLayoutOffsetUpdate", icon, icon, -15000, -15000); }
        catch (GameCallException) { }
        icon["visible"] = false;
        try { Game.CallScript("scr_guiVisibleUpdate", icon, icon, false); }
        catch (GameCallException) { }
        icon["owner"] = standin;
        icon["is_enemy_skill"] = true;
        icon["in_focus"] = true;
        icon["is_open"] = true;
        icon["is_lock"] = false;
        if (icon.Get("map_skills").AsDsMap is { } map && map.GetMap(name) is { } entry)
            entry["KD"] = kd;
        try { Game.CallBuiltinAs("event_user", icon, icon, 1); }
        catch (GameCallException) { }
        return icon;
    }

    // A player's cooldown icons, destroyed at once (their instances, no Destroy events - the card's icons go the
    // same way when its window shuts them).
    private void DestroyCooldownIcons(int slot)
    {
        if (!_cooldownIcons.Remove(slot, out var icons))
            return;
        foreach (var rec in icons.Values)
            if (!rec.Icon.IsNone && rec.Icon.Exists)
                rec.Icon.Destroy(runDestroyEvent: false);
    }

    // A player's icon instance for a skill, for its frame's hover (PartyFrame): null if they've none made now.
    private Instance? IconFor(int slot, string name)
        => _cooldownIcons.TryGetValue(slot, out var icons) && icons.TryGetValue(name, out var rec) && rec.Icon.Exists
            ? rec.Icon : null;

    // The clock's time and what its hover says: the game's 24 hours as they run, and the day's progress in the
    // turns the "Day length" rule counts - 2880 of the game's over the multiplier, a player's own moves in the
    // day (the party shares the day's turns, and each player's share is that count). The seconds say the
    // progress, not the displayed minute: the count moves as the clock does, a turn at a time.
    private void TellClock()
    {
        if (!_clock.Visible || !Time.Available)
            return;
        GameTime now = Time.Now;
        _clock.Label = $"{now.Hours:00}:{now.Minutes:00}";
        _clock.DayFraction = now.DayFraction;
        long dayTurns = (long)(2880 * Math.Max(1.0, _settings.DayLength.Value));
        double secondsOfDay = now.Hours * 3600.0 + now.Minutes * 60.0 + now.Seconds;
        int progress = (int)(secondsOfDay * dayTurns / 86400.0);
        if (progress == _progress && dayTurns == _dayTurns)
            return;
        _progress = progress;
        _dayTurns = dayTurns;
        _clock.Tooltip = _texts.Get("clock.tooltip", progress, dayTurns, $"x{_settings.DayLength.Value:0.0#}");
    }

    // ---- ours, for the others ----

    private void SendOurs()
    {
        DateTime now = DateTime.UtcNow;
        if (now < _nextSend)
            return;
        _nextSend = now + SendEvery;
        if (Ours() is not { } info)
            return;
        string text = info.ToString();
        if (text == _sent && now - _sentAt < Heartbeat)
            return;
        _sent = text;
        _sentAt = now;
        _session.Send(new PartyPacket(text));
    }

    // What our frame shows on the others' screens beyond our state; null with no player.
    private PartyInfo? Ours()
    {
        Instance player = OurPlayer.Instance;
        if (player.IsNone)
            return null;
        try
        {
            GmValue head = StoneForge.Player.Attribute("Head");
            var light = PlayerLight.Of();
            // (Our light as the others get it - for #28, the light not reaching them. The word is for the light
            // itself, not its place moving as our hand's frame changes under it as we walk.)
            if (light != _lightSent)
            {
                if (light.Lit != _lightSent.Lit || light.Radius != _lightSent.Radius
                    || light.Colour != _lightSent.Colour || light.Alpha != _lightSent.Alpha || light.Effect != _lightSent.Effect)
                    _context.Log(light.Lit ? $"Our light, to the others: radius {light.Radius}, effect {light.Effect}, at {light.OffsetX},{light.OffsetY}"
                        : "Our light, to the others: none");
                _lightSent = light;
            }
            var (effects, texts) = Effects(player);
            return new PartyInfo(StoneForge.Player.Level, head.Kind == GmKind.String ? head.AsString : "", (float)StoneForge.Player.HealthCap,
                (float)StoneForge.Player.EnergyCap, StoneForge.Player.InCombat, effects, light, texts);
        }
        catch (Exception e)
        {
            _context.Log($"Party frame: couldn't read our player ({e.Message})");
            return null;
        }
    }

    // The status effects we're under that show an icon, by object name (harmful ones first, at most MaxEffects) -
    // and what each one's hover says of it, as JSON by object name: its description with the numbers filled in
    // (the game's own parse of its text over its data map, which only this game - with the real effect - has),
    // the turns left, and its type and type colour. The others' games have the names only: a hover there shows
    // the name and this text, where a real instance would have its own.
    private static (string[] Names, string Texts) Effects(Instance player)
    {
        var shown = UnitEffects.On(player).Where(effect => effect.Shown).OrderBy(effect => !effect.Harmful)
            .Take(MaxEffects).ToList();
        var texts = new JsonObject();
        foreach (var effect in shown)
            texts[effect.Name] = EffectText(effect);
        return (shown.Select(effect => effect.Name).ToArray(), texts.Count > 0 ? Escape(texts.ToJsonString()) : "");
    }

    // One effect's hover data: its parsed description ("m"), the turns left ("d"), its type and type colour
    // ("t", "c"), and its data map ("x") - what it does, its attribute modifiers and the like (XP_Gain +5,
    // Damage 3...) - which the hover lists as attributes, the numbers' values only the real instance knowing.
    // Read from the effect's own instance - what the game's buff hover would show of a real one.
    private static JsonObject EffectText(GameEffect effect)
    {
        var entry = new JsonObject { ["m"] = "", ["d"] = 0, ["t"] = "", ["c"] = 0 };
        Instance instance = effect.Instance;
        if (instance.IsNone || !instance.Exists)
            return entry;
        try
        {
            entry["m"] = Game.CallScript("scr_parse_atr_text", instance, instance.Get("text_map"), instance.Get("mid_text")).AsString;
            entry["d"] = Math.Max(0, Math.Round(effect.Duration));
            entry["t"] = instance.Get("type") is { Kind: GmKind.String } type ? type.AsString : "";
            entry["c"] = instance.Get("type_col").AsInt;
            if (instance.Get("data").AsDsMap is { Exists: true } data)
                entry["x"] = JsonNode.Parse(data.ToJson());
        }
        catch (Exception) { }
        return entry;
    }

    // A JSON text made safe for the party packet's "|" fields: the one character it could carry inside a
    // string, escaped as JSON may escape it (\u007c reads back as it).
    private static string Escape(string json) => json.Replace("|", "\\u007c");
}
