using System;
using System.Collections.Generic;
using System.Linq;
using LiteNetLib;
using StoneForge;
using StoneshardMP.Features.Areas;
using StoneshardMP.Features.Caravan;
using StoneshardMP.Features.World;
using StoneshardMP.Net;

namespace StoneshardMP.Features.Players;

// How another player's nameplate shows: the "nameplateEnabled" setting's three choices, in their order.
public enum NameplateMode 
{
    Off,
    OnHover,
    Always,
}

// How much of another player's skills the inspection card shows: the "showPlayerSkills" setting's three choices,
// in their order.
public enum PlayerSkillShow
{
    None,
    Actives,
    All,
}

// The other players on our screen: our state sent every other frame and our look when it changes (and to newcomers); each
// player in the same place as us gets a Player object, made again after a room change, gone when they leave or go
// elsewhere. Ctrl+Shift+G: the mirror test - our own player copied two cells to the right, for trying it with one game.
public sealed class PlayerManager
{
    // A player's look and smoothing, kept by player (a room change makes the instance again, not the look).
    private sealed class View
    {
        public required RemotePlayer Player;
        public Instance Unit;
        // (Built from their look: CharacterLook.)
        public CharacterSprites? Sprites;
        public int BuiltVersion = -1;
        public float VisX, VisY;
        public bool Placed;
        // Where they've been, as their states came (when, where), and the last state taken in: drawn a little behind, from
        // these (Step).
        public readonly List<(long At, float X, float Y)> Samples = new();
        public PlayerState? Sampled;
        // The light on their stand-in (an on-unit light effect), and which light it is (PlayerLight).
        public Instance LightEffect;
        public PlayerLight Light;
        // Its frames since the cell was last settled, and which stand-in that was (Step).
        public int Steps;
        public Instance Settled;
        // Their skills as last put on this stand-in (ApplySkills): the halves' texts, null till first put on - and
        // again when the stand-in is made anew (Place), theirs being the Alda record's then.
        public string? AppliedActives;
        public string? AppliedPassives;
    }

    // (A player's object goes when nothing's been heard of where they are for this long.)
    private const long StaleMs = 3000;
    // (Every couple of seconds, what a disconnect left behind is swept (SweepOrphans).)
    private const int SweepEvery = 120;
    // (Another player is drawn this far behind what we've heard - between the positions either side - so states that come
    // late, then several at once, still make a steady walk; a move this far in one step is a jump, drawn at once; how
    // long their positions are kept.)
    private const long DrawBehindMs = 100;
    private const float JumpDistance = 104;
    private const long KeepMs = 1000;
    // The player object's local hit pool stays huge because receiving a remote player's state is not yet combat authority.
    // Its displayed percentage is still exact: the inspection UI works from current / maximum.
    private const double ProxyVitalMaximum = 1000000000;
    private const int MirrorSlot = 99;
    // A stand-in's cell is also settled now and then, for one whose target was occupied before.
    private const int SettleEvery = 30;
    // (A cell we came in on found under another player: ours to step aside from for this long after arriving -
    // later, standing together is a swap's or a follow's doing, theirs to manage. But first the player already
    // there is given this long to be pushed aside for us, as the game pushes an NPC off a tile taken from under
    // it; and a stand-in made on our cell has us step aside for only this long after it was made.)
    private const long ArrivedMs = 4000, YieldWaitMs = 1000, HereMs = 1000, PushMs = 4000;
    // The game's "show loot" bind (global.control_buttons 14, Left Alt by default - scr_control_init).
    private const int ShowLootBind = 14;
    // The layer the game draws its own floating name tags on (o_nameplate's Create): over the world, under
    // its UI stack - the HUD's -12150, a menu's -12500, the black screen's -14000.
    internal const int NameplateDepth = -11025;
    private const int White = 0xFFFFFF, Black = 0, Aqua = 0xFFFF00;
    // The coachman ride's range (DrawRange): a warm gold, by the game's own highlights.
    private static readonly int RideRangeColour = StoneForge.Draw.Rgb(244, 208, 108);

    private readonly ModContext _context;
    private readonly Session _session;
    private readonly Func<bool> _showNames;
    private readonly Func<bool> _inSharedWorld;

    // Whether attacking another player is on offer: the teamkill rule's top level on, and the game's attack-select
    // mode held (MayAttackPlayers below) - CombatSync gates the attack behind it, and Draw and PlayerCursor read
    // the same to show a stand-in as attackable.
    private readonly Func<bool> _allowTeamkill;
    // The colour that offer wears - the stand-in's attack highlight (Draw) and the attack cursor over them
    // (PlayerCursor): the "attackPlayerColor" setting's (the wiring hands it over as the game's drawing reads
    // colours), the game's own attack red by default.
    private readonly Func<int> _attackPlayerColor;
    // The colour a merely-hovered stand-in wears (Draw, while teamkill keeps them unharmed): the "hoverPlayerColor"
    // setting's, white by default - who's who at a glance.
    private readonly Func<int> _hoverPlayerColor;
    private readonly Func<NameplateMode> _nameplateMode;
    private readonly Func<double> _nameplateSize;
    private readonly Func<int> _nameplateColor;
    private readonly Func<double> _nameplateAlpha;
    private readonly Func<double> _nameplateOffsetX;
    private readonly Func<double> _nameplateOffsetY;
    // How much of their skills the inspection card shows (the "showPlayerSkills" setting) - a local look, like
    // the nameplates' mode above: ApplySkills shows that much of what a player's Skills packet carries.
    private readonly Func<PlayerSkillShow> _showPlayerSkills;
    private readonly Player _object;
    private readonly NameplateLayer _layer;
    // (The game's speech cloud sprite, looked up once.)
    private int _cloud = -1;
    private readonly Dictionary<int, View> _views = new();
    private RemotePlayer? _mirror;
    private int _frame;
    private string _sentLook = "";
    private string _sentProfile = "";
    private string _sentSkills = "";
    private bool _wasInGame;
    // The loot key's state this frame (read once, however many stand-ins are drawn), and which frame that was.
    private int _lootKeyFrame = -1;
    private bool _lootKeyHeld;
    // The place we're in, and when we came into it (a player found on our arrival cell steps us aside, once).
    private string? _place;
    private long _enteredAt;
    private bool _steppedAsideLog;
    // (A newcomer's stand-in made on the cell we're standing on: who, and how long we keep trying to step aside
    // for them.)
    private RemotePlayer? _pushedFor;
    private long _pushUntil;

    public PlayerManager(ModContext context, Session session, Func<bool> showNames, Func<bool> inSharedWorld,
        Func<bool> allowTeamkill, Func<int> attackPlayerColor, Func<int> hoverPlayerColor, Func<NameplateMode> nameplateMode,
        Func<double> nameplateSize, Func<int> nameplateColor, Func<double> nameplateAlpha, Func<double> nameplateOffsetX,
        Func<double> nameplateOffsetY, Func<PlayerSkillShow> showPlayerSkills)
    {
        _context = context;
        _session = session;
        _showNames = showNames;
        _inSharedWorld = inSharedWorld;
        _allowTeamkill = allowTeamkill;
        _attackPlayerColor = attackPlayerColor;
        _hoverPlayerColor = hoverPlayerColor;
        _nameplateMode = nameplateMode;
        _nameplateSize = nameplateSize;
        _nameplateColor = nameplateColor;
        _nameplateAlpha = nameplateAlpha;
        _nameplateOffsetX = nameplateOffsetX;
        _nameplateOffsetY = nameplateOffsetY;
        _showPlayerSkills = showPlayerSkills;
        _object = new Player(this);
        context.Objects.Add(_object);
        _layer = new NameplateLayer(this);
        context.Objects.Add(_layer);
        session.On<StatePacket>( (from, r) =>
        {
            from.State = r.State;
            from.StateAt = Environment.TickCount64;
        });
        session.On<LookPacket>( (from, r) =>
        {
            from.Look = r.Json;
            from.LookVersion++;
        });
        session.On<ProfilePacket>( (from, r) => from.Profile = PlayerProfile.Parse(r.Values));
        session.On<SkillsPacket>( (from, r) => from.Skills = PlayerSkills.Parse(r.Values));
        // (A newcomer gets our look at once; a player who's gone takes their object.)
        session.PlayerJoined += _ => { _sentLook = ""; _sentProfile = ""; _sentSkills = ""; };
        session.PlayerLeft += player => Forget(player.Slot);
    }

    /// <summary>The object other players' units are (o_stoneshardmp__player; -1 before the game has it).</summary>
    public int ObjectIndex => _object.Index;

    /// <summary>The game name of that object - for hooking its generated events ("gml_Object_...").</summary>
    public string ObjectName => _object.ObjectName;

    // Whether attacking another player is on offer right now: the teamkill rule's top level on, and the game's
    // attack-select mode held - global.attack_mode_on, the ATTACK_MODE key (Ctrl by default) or the aggressive
    // stance. CombatSync gates the attack behind this, Draw shows a stand-in as attackable by it, and PlayerCursor
    // lets the game's attack cursor onto them by it.
    internal bool MayAttackPlayers => _allowTeamkill() && Game.Global["attack_mode_on"].AsBool;

    // The colour that offer wears (the "attackPlayerColor" setting's).
    internal int AttackPlayerColor => _attackPlayerColor();

    // The colour a hovered stand-in wears, out of the attack-select mode (the "hoverPlayerColor" setting's).
    internal int HoverPlayerColor => _hoverPlayerColor();

    // One of our stand-ins (a player's, or a summon's): the enemy-shaped object the game sees as a unit on its cell.
    internal bool IsStandIn(Instance unit)
        => !unit.IsNone && unit.Exists && unit.Get("object_index").AsInt == ObjectIndex;

    /// <summary>What a player (by slot) is talking or trading with here - none if it's not one we know - or null if they
    /// aren't (TalkSync): a speech cloud over them, and over it.</summary>
    public Func<int, Instance?>? TalkingTo { get; set; }

    /// <summary>What a player (by slot) is in conversation with here - a talk, not a trade - or null if they aren't
    /// (TalkSync): the coachman ride's range draws around whoever's talking to the coachman.</summary>
    public Func<int, Instance?>? TalkingDialogue { get; set; }

    /// <summary>What our own conversation is with - a talk, not a trade, and not a listener's window - or null if we
    /// aren't in one (TalkSync): the coachman ride's range draws around us too, while we're the one talking.</summary>
    public Func<Instance?>? OurDialogue { get; set; }

    /// <summary>For the caravan's travel (CaravanSync): the cell to draw its reach around for a player (by slot) -
    /// while they arrange the travel or ride with it - or null if they aren't.</summary>
    public Func<int, Cell?>? CaravanReach { get; set; }

    /// <summary>Whether a turn round is on (TurnRounds): our own player is not stepped aside across a cell then -
    /// StepAside's and Yield's wait it out - a round's turns are where everyone stands. An area unit on a
    /// stand-in's cell is still pushed off (PushOff): a round's enemy phase is where the race onto one cell most
    /// often happens.</summary>
    public Func<bool> RoundActive { get; set; } = () => false;

    /// <summary>A summon's stand-in - the same object, marked mp_summon (SummonSync) - stepped and drawn by SummonSync.</summary>
    public Action<Instance>? SummonStep { get; set; }
    public Action<Instance>? SummonDraw { get; set; }

    /// <summary>A new stand-in in a cell, for a summon (SummonSync marks it); none before the game has our object.</summary>
    public Instance CreateProxy(Cell cell)
        => _object.Index < 0 ? default : _object.Create(cell.X * 26 + 13, cell.Y * 26 + 13, -(cell.Y * 26 + 13)).Persist();

    /// <summary>A player's character sprite as their stand-in shows it now (-1: none) - what an Astral Phantasm of theirs,
    /// a copy of it, is drawn from.</summary>
    public int? LookOf(int slot)
    {
        if (!_views.TryGetValue(slot, out var view) || view.Sprites is not { IsDisposed: false } sprites || sprites.All.Count == 0)
            return null;
        int row = view.Player.State is { } state ? Math.Clamp((int)state.Row, 0, sprites.All.Count - 1) : 0;
        return sprites.All[row];
    }

    private static bool IsSummon(Instance self) => !self["mp_summon"].IsUndefined;

    // Every frame (the mod's Tick).
    public void Tick()
    {
        _frame++;
        if (Keyboard.Down(Keyboard.Control) && Keyboard.Down(Keyboard.Shift) && Keyboard.Pressed('G'))
            ToggleMirror();
        // (A client not yet in the host's world - making its character - is out of the game to everyone.)
        bool inGame = Gm.InGame && _inSharedWorld();
        // The floating layer the names and clouds draw on (nothing once the game lacks the object - a
        // restart's need; the log says so).
        if (inGame)
            _layer.Ensure();
        PlayerState? mine = null;
        if (inGame)
        {
            mine = OurPlayer.State();
            // (Come into a place - joined, through a door, across the map: another player already on the cell we
            // landed on has us step aside, below.)
            if (mine?.Place != _place)
            {
                _place = mine?.Place;
                _enteredAt = Environment.TickCount64;
                _steppedAsideLog = false;
            }
            // (Just in - joined, or a world (re)loaded with other gear: our look goes first, every time, so the others
            // don't draw us where we are now in what we wore before.)
            bool entering = !_wasInGame;
            if (entering)
                _sentLook = "";
            if (entering || _frame % 30 == 0)
            {
                string look = OurPlayer.Look();
                if (look.Length > 0 && look != _sentLook)
                {
                    _sentLook = look;
                    _session.Send(new LookPacket(look));
                    if (_mirror != null)
                    {
                        _mirror.Look = look;
                        _mirror.LookVersion++;
                    }
                }
            }
            if (mine != null && (entering || _frame % 2 == 0))
                _session.Send(new StatePacket(mine), delivery: DeliveryMethod.Sequenced);
            string profile = OurPlayer.Profile();
            if (profile.Length > 0 && (_frame % 30 == 0 || profile != _sentProfile))
            {
                _sentProfile = profile;
                _session.Send(new ProfilePacket(profile));
                if (_mirror != null)
                    _mirror.Profile = PlayerProfile.Parse(profile);
            }
            // (Our skills, read now and then - the enumeration is the dearest part - and sent when they change: a
            // cast starts a cooldown, a turn takes one off it, a bar swapped or a passive learned changes the set.
            // Like the profile, now and then anyway, so a newcomer has them.)
            if (_frame % 6 == 0)
            {
                string skills = OurPlayer.Skills();
                if (skills != _sentSkills || _frame % 30 == 0)
                {
                    _sentSkills = skills;
                    _session.Send(new SkillsPacket(skills));
                    if (_mirror != null)
                        _mirror.Skills = PlayerSkills.Parse(skills);
                }
            }
            if (_mirror != null && mine != null)
            {
                _mirror.State = mine.Shifted(52);
                _mirror.StateAt = Environment.TickCount64;
            }
        }
        else
        {
            // (Out of the game: coming back is an arrival again.)
            _place = null;
            if (_wasInGame || _frame % 60 == 0)
                // Out of the game: the others' copies of us go.
                _session.Send(new StatePacket(null), delivery: DeliveryMethod.Sequenced);
        }
        _wasInGame = inGame;
        Place(mine);
        Yield(mine);
        StepAside(mine);
        if (_frame % SweepEvery == 0)
            SweepOrphans();
    }

    // Each player in our place has a live Player object; nobody else has one.
    private void Place(PlayerState? mine)
    {
        var players = _session.Players.ToList();
        if (_mirror != null)
            players.Add(_mirror);
        long now = Environment.TickCount64;
        foreach (var player in players)
        {
            if (!_views.TryGetValue(player.Slot, out var view))
                _views[player.Slot] = view = new View { Player = player };
            var state = player.State;
            bool here = mine != null && state != null && state.Place == mine.Place && now - player.StateAt < StaleMs;
            // Off-screen stand-ins can be culled, not gone: Exists is false for those too, and making another then left
            // the culled one behind. There is one stand-in per player until it has really left the world.
            bool exists = !view.Unit.IsNone && !view.Unit.IsGone;
            if (here && !exists && _object.Index >= 0)
            {
                // Clear any duplicate left by an earlier culled stand-in before making its replacement.
                RemoveProxies(player.Slot);
                // A dummy unit starts centred in the remote player's occupied cell. Its own x/y then remain the
                // unit position; VisX/VisY below stay independent, for the player's smooth drawn movement.
                view.Unit = _object.Create(state!.CellX * 26 + 13, state.CellY * 26 + 13, state.Depth).Persist();
                view.Unit["mp_slot"] = player.Slot;
                view.Placed = false;
                // (The new stand-in carries the Alda record's skills: nothing of theirs is on it yet.)
                view.AppliedActives = null;
                view.AppliedPassives = null;
                // (Their stand-in made on the cell we're standing on - they've just come in, and we've been here
                // longer than a moment: we're the ones pushed aside, below, as the game pushes an NPC off a tile
                // taken from under it. When we've only just come in ourselves, both of us are new here, and our
                // own StepAside decides.)
                if (state.Cell == mine!.Cell && now - _enteredAt > HereMs)
                {
                    _pushedFor = player;
                    _pushUntil = now + PushMs;
                    _context.Log($"{player.Name} came in on our cell - stepping aside when we can");
                }
            }
            else if (!here && exists)
            {
                // Taken out quietly (legacy: scr_mp_unit_remove): out of the grids and the turn list, the effects on it
                // with it, and no Destroy event. Left in the turn list, the units' turn - held in a round - reads a
                // unit that's gone, and the game crashes.
                RemoveProxies(player.Slot);
                view.Unit = default;
                // (Its light went with the stand-in - RemoveProxy takes the stand-in's own on-unit effects, the light
                // PlayerLight.Apply put on it among them; the view's record of it goes too, for the next stand-in's
                // light to be made from their packet's.)
                view.LightEffect = default;
                view.Light = default;
            }
        }
    }

    // Another player was on the cell we came into the place on: we step aside onto the free cell nearest ours, as
    // the game's swap moves a character out of the way (scr_change_coordinat). The player already there is pushed
    // aside first (Yield, from their game) - this is the fallback for when they can't be moved (mid-walk, mid-menu,
    // in a round), so it waits a moment for them, and only works just after coming in: later, sharing a cell is a
    // swap's or a follow's doing, theirs to manage. (The game keeps one unit to a cell in its position grid; two on
    // one is what it reads wrong - and what crossing a map onto a player looked like before it stopped the game.)
    private void StepAside(PlayerState? mine)
    {
        long sinceArrival = Environment.TickCount64 - _enteredAt;
        if (mine == null || Rooms.IsChanging || RoundActive() || _frame % 10 != 0
            || sinceArrival < YieldWaitMs || sinceArrival > ArrivedMs)
            return;
        long now = Environment.TickCount64;
        RemotePlayer? squatter = _session.Players.FirstOrDefault(p => p.State is { } state
            && now - p.StateAt < StaleMs && state.Place == mine.Place && state.Cell == mine.Cell);
        if (squatter == null)
            return;
        Instance me = OurPlayer.Instance;
        if (me.IsNone || !Idle(me))
            return;
        if (FreeCellAround(mine.Cell, me) is not { } free)
        {
            if (!_steppedAsideLog)
            {
                _steppedAsideLog = true;
                _context.Log($"{squatter.Name} is on the cell we came in on, and there's no free cell beside it");
            }
            return;
        }
        Game.CallScript("scr_change_coordinat", me, free.Center.X, free.Center.Y);
        _steppedAsideLog = true;
        _context.Log($"Stepped aside to {free} - {squatter.Name} was on the cell we came in on");
    }

    // Standing still: no path, not moving, on its cell, free to move (Follow's, for our own player here).
    private static bool Idle(Instance me)
        => me.Get("path").AsReal <= 0.5 && !me.Get("is_moving").AsBool && !me.Get("lock_movement").AsBool
            && me.Get("xx").AsReal == me.Get("x").AsReal && me.Get("yy").AsReal == me.Get("y").AsReal;

    // The free cell nearest one, as the game pushes an NPC off a tile taken from under it (scr_unit_push_from_tile:
    // scr_free_tile_array around the tile, the nearest of them here). Null with none. (Not the game's
    // scr_mpgridFindNearestFreeCell: that searches only along the line from the player to the cell asked - useless
    // for the cell we're standing on, a line of one point, "no free cell" whatever was around.)
    private static Cell? FreeCellAround(Cell cell, Instance me)
    {
        var (x, y) = cell.Center;
        // (All the offsets, not one at random; the push's own call - the defaults alone, no asking after the newgrid:
        // freshly into a place that grid can still read as blocking every tile around, and the game's own push has
        // never needed it.)
        using GmArray? free = Game.CallScript("scr_free_tile_array", default, x, y, 1).AsArray;
        if (free is { Length: >= 2 })
        {
            Cell best = default;
            int bestDistance = int.MaxValue;
            for (int i = 0; i + 1 < free.Length; i += 2)
            {
                Cell found = cell.Offset(free[i].AsInt / Cell.Size, free[i + 1].AsInt / Cell.Size);
                int distance = Math.Abs(found.X - cell.X) + Math.Abs(found.Y - cell.Y);
                if (distance < bestDistance)
                {
                    best = found;
                    bestDistance = distance;
                }
            }
            return best;
        }
        // (What a move itself needs, then: a cell beside it nothing stands on, and ground to stand on.)
        Cell? nearest = null;
        int nearestDistance = int.MaxValue;
        foreach (Cell aside in cell.Neighbours)
        {
            if (aside.X < 0 || aside.Y < 0 || !Units.CanTake(me, aside))
                continue;
            if (!Game.CallScript("scr_is_ground", default, aside.Center.X, aside.Center.Y).AsBool)
                continue;
            int distance = Math.Abs(aside.X - cell.X) + Math.Abs(aside.Y - cell.Y);
            if (distance < nearestDistance)
            {
                nearest = aside;
                nearestDistance = distance;
            }
        }
        return nearest;
    }

    // A newcomer's stand-in was made on the cell we're standing on: we were there first, but the cell is theirs
    // now - we step aside onto the free cell nearest ours, as the game's swap moves a character out of the way
    // (scr_change_coordinat). Only while the overlap lasts, only standing still, and never in a round: mid-walk,
    // mid-menu or mid-turn we're left to finish, and their own StepAside takes the cell instead if we don't move.
    private void Yield(PlayerState? mine)
    {
        RemotePlayer? pushing = _pushedFor;
        if (mine == null || pushing == null || Environment.TickCount64 > _pushUntil)
        {
            _pushedFor = null;
            _pushUntil = 0;
            return;
        }
        Instance me = OurPlayer.Instance;
        if (me.IsNone || Rooms.IsChanging || RoundActive() || !Idle(me))
            return;
        if (FreeCellAround(mine.Cell, me) is not { } free)
        {
            if (!_steppedAsideLog)
            {
                _steppedAsideLog = true;
                _context.Log($"{pushing.Name} came in on the cell we're on, and there's no free cell beside it");
            }
            return;
        }
        // (One push, said once: the pending of it goes before anything the move or the log could do - the game's own
        // push pushes once, and a second scr_change_coordinat here would yank us back off whatever walk we'd begun.)
        _pushedFor = null;
        Game.CallScript("scr_change_coordinat", me, free.Center.X, free.Center.Y);
        _context.Log($"Stepped aside to {free} for {pushing.Name}, who came in on our cell");
    }

    // An area unit standing on the cell a player's stand-in is drawn on: the unit stepped there in the race its step
    // and the player's walk onto one cell allow (scr_turn reads the position grid as it walks, and the stand-in's cell
    // hadn't caught up with where its player was - the state still in flight, or the unit on the cell all along), and
    // the stand-in - drawn where their player is - can't take the cell while the unit's on it (CanTake), so it stays
    // registered where it was while the two are drawn on one tile, the host's end only: their end never shows it,
    // holding the owner's copies off our player's cell (AreaUnits). The unit is pushed off to the free cell nearest
    // it, as the game pushes an NPC off a tile taken from under it (scr_unit_push_from_tile), and the stand-in takes
    // the cell once it's free (Step). Not stand-ins - players' own, StepAside's and Yield's to settle - nor our own
    // player, whose cell a stand-in waits out rather than displaces us from. A round no longer holds it back: the
    // round's enemy phase is where this race most often happens - the round moves on and lets the enemies' turn go
    // as soon as every player has acted, before the stand-in's cell has caught up with a player who just walked
    // (their state still in flight), so the enemy steps onto the cell there as anywhere else, and there the
    // player's cell wins as anywhere else. Only a room's change holds it back. Mid-round the push is as safe as
    // elsewhere: the unit's step ends where it was put (force_stop below), its next turn starting from there, and
    // the stand-in taking the cell seals it - scr_turn reads the position grid as it walks, so no unit steps back
    // onto a cell the stand-in is registered on.
    private void PushOff(View view, Cell cell)
    {
        if (Rooms.IsChanging)
            return;
        Instance occupant = Units.At(cell);
        if (occupant.IsNone || occupant.IsGone || !occupant.Exists || IsStandIn(occupant)
            || occupant.Equals(OurPlayer.Instance))
            return;
        if (FreeCellAround(cell, occupant) is not { } free)
            return;
        // (Units.Move, snapped: it writes both grids for whatever stands there - a walk left mid-step included, its
        // drawn x / y set with its cell - where the game's own scr_change_coordinat leaves an NPC's new cell out of
        // the position grid unless asked for it, and CombatSync reads that call for displacements of its own.)
        Units.Move(occupant, free, snap: true);
        // (Its walk stopped as any forced move stops one (scr_change_coordinat sets these on whatever it moves, and
        // CombatSync's Swapped with it): mid-step, the step it was on ends here, its next turn starting from where
        // it was put. Its sprite's own walk frames settle as any unit's do.)
        occupant["force_stop"] = true;
        occupant["is_moving"] = true;
        _context.Log($"Pushed a unit off {cell} to {free} - {view.Player.Name}'s stand-in is drawn on it");
    }

    // A player's Step: follows their state, drawn a little behind it (DrawBehindMs) from the positions they've had - a
    // steady walk however the states come - and at once for jumps.
    internal void Step(Instance self)
    {
        // CombatSync puts Unbreakable back for a stand-in's click events, so clicking it still does nothing; clear it
        // again for the game's damage lookups, which skip Unbreakable enemies (scr_tile_get_instance).
        if (self.Get("Unbreakable").AsBool)
            self["Unbreakable"] = false;
        if (IsSummon(self))
        {
            SummonStep?.Invoke(self);
            return;
        }
        if (ViewOf(self) is not { Player.State: { } state } view)
            return;
        long now = Environment.TickCount64;
        Instance stand = self.Persist();
        bool settle = ++view.Steps >= SettleEvery || !stand.Equals(view.Settled);
        if (settle)
        {
            view.Steps = 0;
            view.Settled = stand;
        }
        if (!ReferenceEquals(state, view.Sampled))
        {
            view.Sampled = state;
            view.Samples.Add((view.Player.StateAt > 0 ? view.Player.StateAt : now, state.X, state.Y));
            while (view.Samples.Count > 2 && now - view.Samples[0].At > KeepMs)
                view.Samples.RemoveAt(0);
        }
        var (x, y) = DrawnAt(view.Samples, now - DrawBehindMs, state);
        if (!view.Placed || Math.Abs(view.VisX - x) + Math.Abs(view.VisY - y) > JumpDistance)
            view.Placed = true;
        view.VisX = x;
        view.VisY = y;
        // Keep the real unit in the occupancy grids too. That lets the game recognize a player as a character,
        // while Draw deliberately uses the remote player's smoother visual position instead. Only onto a free cell (or
        // its own): our player, or an area unit, may be there for a moment - taking it would overwrite that unit in the
        // position grid, and the game crashes on it. It catches up once the cell's free - an area unit on it is pushed
        // off instead, the cell being the player's (PushOff). Snapped there, never walked: a
        // walking unit clears the cell it leaves as it starts, whoever's come onto it since (it's drawn from VisX / VisY).
        // Only across cells, or now and then for one it couldn't take before. An action such as a client's pickup passes
        // a turn without moving them; needlessly moving the stand-in again read its old cell while that turn was under way.
        if (settle || Units.CellOf(self) != state.Cell)
        {
            if (Units.CanTake(self, state.Cell))
                Units.Move(self, state.Cell, snap: true);
            // (An area unit on the cell their player is on: it stepped there in the race its step and the player's
            // walk onto one cell allow - the host's end of it, their end holding the copy off (AreaUnits). The
            // stand-in, drawn where their player is, can't take the cell while the unit's on it, so the two would be
            // drawn on one tile for as long as it stands there; the unit is pushed off, as the game pushes an NPC off
            // a tile taken from under it (PushOff).)
            else
                PushOff(view, state.Cell);
            // (In both grids at its player's cell (UnitGrids): made on that very cell, the move above is
            // no move at all to Units.Move - nothing written - and the stand-in stood in neither grid,
            // its cell free for the owner's units to walk onto, ours drawn through theirs. Guarded there:
            // whoever stands on the cell here keeps it.)
            if (Units.CellOf(self) == state.Cell)
                UnitGrids.Register(self);
        }
        // No turns: it has no AI, and its player's game runs them (o_enemy's Create put it in our player's list of units
        // to run each turn; between turns only - never while the turn walks the list).
        Instance me = self.Persist();
        Units.RemoveFromTurns(listed => listed.Equals(me));
        self["name"] = view.Player.Name;
        self["type"] = "Player";
        self["desc"] = "Another player.";
        self["ai_is_on"] = false;
        // (Neutral, breakable, not Unbreakable: a swappable, hittable unit as a player is - friendly fire (#79). It
        // stays passive through ai_is_on and being out of the turns, and unkillable through its HP and is_full_destroy.
        // Auto-targeting is kept off it by TargetingSync.)
        self["is_neutral"] = true;
        self["is_player_enemy"] = false;
        self["Unbreakable"] = false;
        self["can_broke"] = true;
        // (Enemies go for it as for the player - CombatSync: what they do to it goes to its player's game.)
        self["is_ignored_by_enemies"] = false;
        self["roomEntityIsSavable"] = false;
        self["can_drop_loot"] = false;
        self["is_full_destroy"] = false;
        self["max_hp"] = ProxyVitalMaximum;
        self["HP"] = ProxyVital(state.Health, state.MaxHealth);
        self["max_mp"] = ProxyVitalMaximum;
        self["MP"] = ProxyVital(state.Energy, state.MaxEnergy);
        ApplyProfile(self, view.Player.Profile);
        ApplySkills(self, view);
        // The light they carry, lighting what's around them here as it does in their game.
        var wantedLight = view.Player.Party?.Light ?? default;
        // (The light itself changed - lit or not, its effect, the flame that effect draws, radius, colour, brightness -
        // not its place shifting as their hand's frame changes under it: the word below is for the light, and the game's
        // own scripts hang and swing it here, frame by frame.)
        bool lightChanged = wantedLight.Lit != view.Light.Lit || wantedLight.Radius != view.Light.Radius
            || wantedLight.Colour != view.Light.Colour || wantedLight.Alpha != view.Light.Alpha
            || wantedLight.Effect != view.Light.Effect || wantedLight.Flame != view.Light.Flame;
        PlayerLight.Apply(self, ref view.LightEffect, ref view.Light, wantedLight);
        // (Their light here - for #28, the light not reaching the others: whether the game made its light for them.)
        if (lightChanged)
            _context.Log(wantedLight.Lit
                ? $"{view.Player.Name}'s light here: radius {wantedLight.Radius}, at {wantedLight.OffsetX},{wantedLight.OffsetY}, " + (view.LightEffect.Exists
                    ? (Instance.Of(view.LightEffect.Get("light")).Exists ? "lit" : "its light effect made, but no light in it") : "the light effect couldn't be made")
                : $"{view.Player.Name}'s light here: none");
        self["depth"] = state.Depth;
    }

    // A player's Draw Begin: its sprites built again when their look has changed.
    internal void Build(Instance self)
    {
        if (IsSummon(self))
            return;
        if (ViewOf(self) is not { } view || view.BuiltVersion == view.Player.LookVersion || view.Player.Look.Length == 0)
            return;
        view.BuiltVersion = view.Player.LookVersion;
        // (By the game's own compositor, as our player's are; the old ones go once the new ones are made.)
        if (CharacterLook.FromJson(view.Player.Look)?.Build() is not { } built)
        {
            _context.Log($"Couldn't build {view.Player.Name}'s look");
            return;
        }
        view.Sprites?.Dispose();
        view.Sprites = built;
    }

    // A player's Draw: their shadow and their look. Their name and speech cloud draw on the floating name
    // layer (DrawOverlays) - this draw shares the unit's depth, and a building in front of them would cover
    // them, while the game's menus and black screen would sit under a Draw End's.
    internal void Draw(Instance self)
    {
        // (As DrawOverlays: a throw here lets the game's own Draw run in its place - this one draws the stand-in
        // whole, and a half-drawn one is better than whatever its inherited event would make of it.)
        try { DrawOne(self); }
        catch (Exception e) { _logOnce("stand-in", e); }
    }

    private void DrawOne(Instance self)
    {
        if (IsSummon(self))
        {
            SummonDraw?.Invoke(self);
            return;
        }
        if (ViewOf(self) is not { Player.State: { } state, Sprites: { IsDisposed: false } sprites } view || !state.Visible)
            return;
        // (The row their game draws them from: o_player's pick of its five.)
        int sprite = sprites.All[Math.Clamp((int)state.Row, 0, sprites.All.Count - 1)];
        if (!StoneForge.Draw.SpriteExists(sprite))
            sprite = sprites.Normal;
        if (!StoneForge.Draw.SpriteExists(sprite))
            return;
        if (state.ShadowAlpha > 0 && StoneForge.Draw.SpriteExists(state.ShadowSprite))
            StoneForge.Draw.SpriteExt(state.ShadowSprite, 0, view.VisX + (state.ShadowX - state.X), view.VisY + (state.ShadowY - state.Y),
                state.ShadowScaleX, state.ShadowScaleY, 0, Black, state.ShadowAlpha);
        StoneForge.Draw.SpriteExt(sprite, state.Frame, view.VisX, view.VisY, state.ScaleX, state.ScaleY, state.Angle, White, state.Alpha);
        // The cursor on a stand-in - the hover the game's own test (scr_hl_check, as its highlights ask it):
        // the stand-in wears the game's own highlight, outline and all, as any enemy does under the cursor. The
        // game can't make one: its highlight copies the unit its compositor rendered, and a stand-in's look is
        // drawn here, never by the compositor. Attacking on offer (the mode held, teamkill on) it wears the
        // attack-player colour, not the game's red - that much is ours to choose; merely hovered, out of the
        // mode, whatever teamkill says, the hover-player colour: who's who at a glance. In the mode with
        // teamkill off it stays unadorned - no offer is made, so no hint of one.
        if (_inSharedWorld() && Game.CallScript("scr_hl_check", self).AsBool)
        {
            bool attackMode = Game.Global["attack_mode_on"].AsBool;
            // (MayAttackPlayers is the mode held with teamkill on; out of the mode a player is hovered, never
            // attacked - teamkill makes no difference to that.)
            if (MayAttackPlayers || !attackMode)
            {
                int colour = attackMode ? AttackPlayerColor : HoverPlayerColor;
                Game.CallScript("scr_drawSpriteHighlight", self, sprite, state.Frame, view.VisX, view.VisY,
                    state.ScaleX, state.ScaleY, state.Angle, colour, state.Alpha, state.Alpha * 0.3);
            }
        }
    }

    // The floating layer's Draw (NameplateLayer): every player's name - as the nameplates setting chose - their
    // speech cloud, and the coachman ride's range around whoever is talking to the coachman. On the game's own
    // floating-name depth (o_nameplate's -11025): over the world's buildings, which share a stand-in's depth,
    // and under the game's UI stack, whose menus and black screen would sit under a Draw End's.
    internal void DrawOverlays()
    {
        // (A draw that throws must never let the throw out: the hook's boundary would let the game's own Draw run
        // in its place, and this layer's instance has no sprite - the game stops on it, "trying to draw
        // non-existing sprite", as a client's first moments here did. One bad view is skipped, one bad frame
        // draws nothing; the log has the first of each.)
        try
        {
            NameplateMode mode = _nameplateMode();
            foreach (View view in _views.Values)
            {
                // (The stand-ins their Draw drew: live, visible, with a built look - a name over an invisible
                // stand-in would float alone, and a culled one is off screen.)
                if (view.Unit.IsNone || view.Unit.IsGone
                    || view.Player.State is not { } state || !state.Visible
                    || view.Sprites is not { IsDisposed: false })
                    continue;
                try
                {
                    if (_showNames() && mode != NameplateMode.Off
                        && (mode == NameplateMode.Always
                            || (mode == NameplateMode.OnHover && (Mouse.Unit.Equals(view.Unit) || LootKeyHeld()))))
                        DrawName(view);
                    DrawCloud(view);
                    DrawRange(view);
                }
                catch (Exception e) { _logOnce("nameplates", e); }
            }
            // Ours: the other games see the reach around the talker (above); our own talk draws it here too -
            // around us, as OurDialogue has it (a listener's window is no talk of ours: no range then).
            if (OurDialogue?.Invoke() is { } ours && (CartRide.IsCoachman(ours) || CartTravel.IsVerrenCart(ours))
                && OurPlayer.State() is { Visible: true } mine)
                DrawReach(mine.CellX, mine.CellY);
        }
        catch (Exception e) { _logOnce("nameplates", e); }
    }

    // Logs a draw failure once (a draw runs every frame: one line, not a thousand).
    private bool _loggedDrawFailure;
    private void _logOnce(string what, Exception e)
    {
        if (_loggedDrawFailure)
            return;
        _loggedDrawFailure = true;
        _context.Log($"The {what} draw threw and is skipped until it can: {e.Message}");
    }

    // Their name over them, in the world's font. As the game's own scr_drawText: the name scales with the
    // size setting (half the font, times it), while its bottom stays a fixed 36 over their sprite origin -
    // anchored to their head, growing upward as it gets bigger. The X and Y offset settings move the name
    // from that anchor, in pixels (minus to the left / up). Alpha is a draw state, not a colour's top byte:
    // GameMaker reads only 24 bits of colour, which is why the opacity slider used to do nothing.
    private void DrawName(View view)
    {
        double size = _nameplateSize();
        int color = _nameplateColor();
        double alpha = _nameplateAlpha();
        double offsetX = _nameplateOffsetX();
        double offsetY = _nameplateOffsetY();
        double scale = 0.5 * size;
        double shadow = 2 * scale;
        int oldHalign = Game.CallBuiltin("draw_get_halign").AsInt, oldValign = Game.CallBuiltin("draw_get_valign").AsInt;
        double oldAlpha = Game.CallBuiltin("draw_get_alpha").AsReal;
        int oldColour = Game.CallBuiltin("draw_get_colour").AsInt;
        Game.CallBuiltin("draw_set_halign", StoneForge.Draw.AlignCenter);
        Game.CallBuiltin("draw_set_valign", StoneForge.Draw.AlignBottom);
        Game.CallBuiltin("draw_set_alpha", Math.Clamp(alpha, 0, 1));
        Game.CallBuiltin("draw_set_colour", Black);
        Game.CallBuiltin("draw_text_transformed", view.VisX + offsetX + shadow, view.VisY - 36 + offsetY + shadow, view.Player.Name, scale, scale, 0);
        Game.CallBuiltin("draw_set_colour", color & 0xFFFFFF);
        Game.CallBuiltin("draw_text_transformed", view.VisX + offsetX, view.VisY - 36 + offsetY, view.Player.Name, scale, scale, 0);
        Game.CallBuiltin("draw_set_alpha", oldAlpha);
        Game.CallBuiltin("draw_set_colour", oldColour);
        Game.CallBuiltin("draw_set_halign", oldHalign);
        Game.CallBuiltin("draw_set_valign", oldValign);
    }

    // Talking or trading: the game's speech cloud bobbing over them (over their name), and over their NPC.
    private void DrawCloud(View view)
    {
        if (TalkingTo?.Invoke(view.Player.Slot) is not { } npc)
            return;
        if (_cloud < 0)
            _cloud = Gm.AssetGetIndex("s_dialogue_cloud");
        int frame = (int)(Environment.TickCount64 / 140 % 6);
        double bob = Math.Round(Math.Sin(Environment.TickCount64 / 300.0) * 1.5);
        StoneForge.Draw.SpriteExt(_cloud, frame, view.VisX - 7, view.VisY - 50 + bob);
        if (npc.Exists)
            StoneForge.Draw.SpriteExt(_cloud, frame, npc.Get("x").AsReal - 7, npc.Get("bbox_top").AsReal - 2 + bob);
    }

    // The carriage rides' range (CartRide, CartTravel, and the caravan's travel - CaravanSync): a ride carries the
    // players within CartRide.Reach cells of the rider's cell, and while someone here is talking to the coachman or
    // to Verren's cart, that reach shows around them - whoever stands in the square when the talk turns to a ride
    // rides along in the dark. The caravan's travel has no talk of its own: its host's reach comes as their word of
    // it (CaravanReach). The game's tile distance (Cell.DistanceTo) counts a diagonal as one step, so the reach is a
    // square, not a circle.
    private void DrawRange(View view)
    {
        if (CaravanReach?.Invoke(view.Player.Slot) is { } caravan)
        {
            DrawReach(caravan.X, caravan.Y);
            return;
        }
        if (TalkingDialogue?.Invoke(view.Player.Slot) is not { } npc
            || !(CartRide.IsCoachman(npc) || CartTravel.IsVerrenCart(npc))
            || view.Player.State is not { } state)
            return;
        DrawReach(state.CellX, state.CellY);
    }

    private void DrawReach(int cellX, int cellY)
    {
        double x1 = (cellX - CartRide.Reach) * Cell.Size, y1 = (cellY - CartRide.Reach) * Cell.Size;
        double x2 = (cellX + CartRide.Reach + 1) * Cell.Size, y2 = (cellY + CartRide.Reach + 1) * Cell.Size;
        // (The draw state is the game's while this layer draws: the rectangles set it - put it back.)
        double oldAlpha = Game.CallBuiltin("draw_get_alpha").AsReal;
        int oldColour = Game.CallBuiltin("draw_get_colour").AsInt;
        StoneForge.Draw.Rectangle(x1, y1, x2, y2, RideRangeColour, 0.1, outline: false);
        StoneForge.Draw.Rectangle(x1, y1, x2, y2, RideRangeColour,
            0.45 + 0.15 * Math.Sin(Environment.TickCount64 / 400.0), outline: true);
        Game.CallBuiltin("draw_set_alpha", oldAlpha);
        Game.CallBuiltin("draw_set_colour", oldColour);
    }

    // The vanilla show-loot key, read the game's way (scr_check_keyboard_array: its binds, so a rebinding
    // counts, and text being typed holds it off). Held, it highlights the loot around - and shows every
    // player's nameplate. Once a frame: a script call per stand-in per draw would be wasteful.
    private bool LootKeyHeld()
    {
        if (_lootKeyFrame != _frame)
        {
            _lootKeyFrame = _frame;
            _lootKeyHeld = Game.CallScript("scr_check_keyboard_array", default, ShowLootBind).AsBool;
        }
        return _lootKeyHeld;
    }

    // Everything gone (the mod switched off): the players and their sprites.
    public void Clear()
    {
        foreach (int slot in _views.Keys.ToList())
            Forget(slot);
        _mirror = null;
    }

    private void ToggleMirror()
    {
        if (_mirror == null)
        {
            _mirror = new RemotePlayer(MirrorSlot, "Mirror", _context.Manifest.Version);
            _sentLook = "";
            _context.Log("Mirror test on: a copy of you two cells to the right (Ctrl+Shift+G again: off)");
        }
        else
        {
            _mirror = null;
            Forget(MirrorSlot);
            _context.Log("Mirror test off");
        }
    }

    /// <summary>Their stand-in instance here, cleared (a manual clear from their party frame): their view and every
    /// stand-in for them here, culled duplicates included, gone - if they're in our place it's made again from their
    /// next state (Place). Their entry in the session is untouched: they stay a player here.</summary>
    internal void ClearInstance(int slot) => Forget(slot);

    private void Forget(int slot)
    {
        _views.Remove(slot, out var view);
        view?.Sprites?.Dispose();
        if (Game.Running)
            RemoveProxies(slot);
    }

    // Every couple of seconds: what an unexpected disconnect left behind, taken out. A player leaving does both at
    // once (PlayerLeft: Forget - the view, its sprites, every stand-in for them), but a removal that couldn't finish
    // leaves them for good: the game not running (RemoveProxies can't touch instances then), a game call that threw
    // halfway, a player removed from the session with no PlayerLeft raised (a handler that threw before ours). Over
    // a session of crashes and reconnects those pile up - stand-ins with no player behind them, and views of players
    // long gone. Swept here: a view of one no longer in the session (the mirror's, only while it's on), and every
    // stand-in whose slot has no such view, or that isn't the view's own unit (a duplicate stranded off screen, or
    // one made without its slot set). A summon's stand-in is SummonSync's, in its own list - untouched.
    private void SweepOrphans()
    {
        if (!Gm.InGame || Rooms.IsChanging || _object.Index < 0)
            return;
        int views = 0;
        foreach (var (slot, view) in _views.ToList())
        {
            // (A view is a player's while that very player is in the session - a slot taken by another player
            // leaves the old one's view stale - or the mirror's, while it's on.)
            bool live = slot == MirrorSlot
                ? _mirror != null && view.Player == _mirror
                : _session.Players.Any(p => p.Slot == slot && p == view.Player);
            if (live)
                continue;
            Forget(slot);
            views++;
        }
        int standIns = 0;
        foreach (Instance unit in Instances.All(_object, includeCulled: true))
        {
            if (IsSummon(unit))
                continue;
            bool live = unit.Get("mp_slot") is { Kind: GmKind.Real } slot
                && _views.TryGetValue(slot.AsInt, out var view) && !view.Unit.IsNone && view.Unit.Equals(unit);
            if (live)
                continue;
            RemoveProxy(unit);
            standIns++;
        }
        if (views > 0 || standIns > 0)
            _context.Log($"Swept what gone players left behind: {views} view(s), {standIns} stand-in(s)");
    }

    // Every stand-in for a leaving player, including duplicates stranded off screen. Summons use the same object but
    // belong to SummonSync, which removes them from its own list when their caster leaves.
    private void RemoveProxies(int slot)
    {
        foreach (Instance unit in Instances.All(_object, includeCulled: true))
        {
            if (IsSummon(unit) || unit.Get("mp_slot") is not { Kind: GmKind.Real } value || value.AsInt != slot)
                continue;
            RemoveProxy(unit);
        }
    }

    // Units.Remove ignores a deactivated unit. Bring a culled stand-in back first so it also leaves the grids, turns,
    // factions and effects, without running the inherited Destroy event - and it must leave the culling controller's
    // list as it goes (CullingList.Release, not a raw activate): destroyed while still listed there, its id stays in
    // the list, and the controller's walk - which reads each listed instance with no instance_exists check - reads one
    // that's gone, and the game stops. SummonSync uses this for its stand-ins too.
    internal static void RemoveProxy(Instance unit)
    {
        if (unit.IsNone || unit.IsGone)
            return;
        if (unit.IsCulled)
            CullingList.Release(unit);
        // Its Explore window goes first, as the game's own enemy death does (o_enemy's Destroy:
        // scr_exploreMenuClose - AreaUnits' RemoveUnit): we take the stand-in out without its Destroy event, so
        // the window would stay open - and its skill icons hold the stand-in's skill maps and passive instances,
        // which go with it below.
        int goneId = unit.Get("id").AsInt;
        Instance owner = unit.Persist();
        Game.CallScript("scr_exploreMenuClose", default, goneId);
        CloseExplore(owner);
        // Its effects and its passive skills go out quietly, their Destroy events skipped (AreaUnits' KillEffects
        // and KillPassiveSkills): the events are the game's own death's bookkeeping, and a stand-in taken out
        // quietly has none of it coming - the torch's putting away (an effect's Destroy) reaches the skill
        // instances with is_open set across the unit's skill sets' ids, dead once the skills are taken.
        KillEffects(unit);
        // Its own on-unit effects go with their Destroy events, as the game's death takes them (scr_onUnitEffectsDestroy,
        // o_unit's Destroy) - AreaUnits' RemoveUnit does the same for its copies: the light PlayerLight.Apply put on
        // it, each one's light child destroyed with it (o_onUnitEffectLight's Destroy). The quiet taking above reaches
        // only the buffs; these are matched by their owner, and left on a stand-in taken out quietly, their light
        // hangs where it stood.
        Game.CallScript("scr_onUnitEffectsDestroy", unit);
        KillPassiveSkills(unit);
        Units.Remove(unit);
    }

    // A stand-in's Explore window, shut for good before it goes (AreaUnits' CloseExplore, word for word): its
    // skill icons shut and destroyed at once - the card's render holds the stand-in's own skill maps, shared with
    // its icons, and they go with the stand-in - and any window of its the game's close missed destroyed outright
    // (its user event 15), and the cursor's inspect target cleared if it was the stand-in.
    private static void CloseExplore(Instance gone)
    {
        gone = gone.Persist();
        foreach (Instance icon in Instances.All(Gm.AssetGetIndex("o_skill_ico")))
            if (icon.Exists && Instance.Of(icon.Get("owner")).Persist().Equals(gone))
            {
                icon["is_open"] = false;
                icon.Destroy(runDestroyEvent: false);
            }
        foreach (Instance window in Instances.All(Gm.AssetGetIndex("o_exploreMenu")))
            if (window.Exists && Instance.Of(window.Get("unit")).Persist().Equals(gone))
                window.Destroy();
        if (Instance.Of(Game.Global["unit_inspect_id"]).Persist().Equals(gone))
            Game.Global["unit_inspect_id"] = -4;
    }

    // A stand-in's effects, destroyed at once and without their Destroy events (see AreaUnits' KillEffects): the
    // events are the game's own death's bookkeeping, and one of them - the torch's putting away - reaches the
    // stand-in's skill instances with is_open set across its skill sets' ids, dead once the skills are taken.
    private static void KillEffects(Instance unit)
    {
        if (unit.IsNone || !unit.Exists)
            return;
        Instance owner = unit.Persist();
        foreach (Instance effect in Instances.All(Gm.AssetGetIndex("c_abstract_states"), includeCulled: true))
            if (effect.Exists && Instance.Of(effect.Get("target")).Persist().Equals(owner))
                effect.Destroy(runDestroyEvent: false);
    }

    // A stand-in's passive skills, destroyed at once: Units.Remove takes them too, but only marked for the frame's end
    // (the game's instance_destroy's second word) - a tick of theirs still this frame would read the stand-in, gone
    // since (see AreaUnits' KillPassiveSkills, the Mannshire orchard's beehive).
    private static void KillPassiveSkills(Instance unit)
    {
        if (unit.IsNone)
            return;
        Instance owner = unit.Persist();
        foreach (Instance skill in Instances.All(GameObjectId.o_skill_passive, includeCulled: true))
            if (skill.Exists && Instance.Of(skill.Get("owner")).Persist().Equals(owner))
                skill.Destroy(runDestroyEvent: false);
    }

    /// <summary>The object standing for a player in our game (none if they've none here now).</summary>
    public Instance UnitOf(int slot)
        => _views.TryGetValue(slot, out var view) && !view.Unit.IsNone && view.Unit.Exists ? view.Unit : default;

    // Where a player is drawn at time t: between the positions they had either side of it, or at the nearer end - and at
    // the later one across a jump (a door, a fast travel), never walked between.
    private static (float X, float Y) DrawnAt(List<(long At, float X, float Y)> samples, long t, PlayerState state)
    {
        if (samples.Count == 0)
            return (state.X, state.Y);
        if (t <= samples[0].At)
            return (samples[0].X, samples[0].Y);
        for (int i = 0; i + 1 < samples.Count; i++)
        {
            var (at, x, y) = samples[i];
            var next = samples[i + 1];
            if (t >= next.At)
                continue;
            if (Math.Abs(next.X - x) + Math.Abs(next.Y - y) > JumpDistance || next.At <= at)
                return (x, y);
            float f = (float)(t - at) / (next.At - at);
            return (x + (next.X - x) * f, y + (next.Y - y) * f);
        }
        var last = samples[^1];
        return (last.X, last.Y);
    }

    private View? ViewOf(Instance self)
    {
        int slot = self["mp_slot"].AsInt;
        return self["mp_slot"].IsUndefined ? null : _views.GetValueOrDefault(slot);
    }

    private static double ProxyVital(float current, float maximum)
    {
        double fraction = maximum > 0 ? Math.Clamp(current / maximum, 0, 1) : 1;
        // An actual zero would make o_enemy run its death event locally. One against this maximum displays as 0%.
        return Math.Max(1, Math.Round(ProxyVitalMaximum * fraction));
    }

    private static void ApplyProfile(Instance unit, PlayerProfile? profile)
    {
        for (int i = 0; i < PlayerProfile.AllNames.Length; i++)
            unit[PlayerProfile.AllNames[i]] = profile?.Values[i] ?? 0;
    }

    // Their skills on their stand-in, so the game's inspection card shows them as it shows an enemy's: the actives
    // in its skill_active_set with their cooldowns in its map_skills (the entries its icons read), and their open
    // passives made as the game's own enemy passives are (their instances in its pass_skill list, open). Put on
    // only what changed since last time (their texts): a cooldown counts down every turn, and the card, open, reads
    // the same map entry - so a count goes down under it. Nothing is taken off an open card's unit (ApplyActives'
    // removals, ApplyPassives whole): its icons hold the maps and the passive instances themselves, and taking
    // them would stop the game in the card's next draw; what waits is put on when the card's shut.
    private void ApplySkills(Instance unit, View view)
    {
        // What this screen shows of their skills (the "showPlayerSkills" setting): none - the Alda record's
        // cleared below even before their first packet; actives only, their passives left off; or all of theirs.
        // The skills everyone has are left out either way (GenericActives/GenericPassives): they say nothing
        // about the player, and the card is short. Changing the setting re-puts the stand-ins as it next steps
        // them: what it shows then differs from what was applied, in their texts.
        PlayerSkillShow show = _showPlayerSkills();
        PlayerSkills? sent = view.Player.Skills;
        if (sent == null && show != PlayerSkillShow.None)
            return;
        PlayerSkills skills = show switch
        {
            PlayerSkillShow.None => NoSkills,
            PlayerSkillShow.Actives => new PlayerSkills(ShownActives(sent), Array.Empty<string>()),
            _ => new PlayerSkills(ShownActives(sent), ShownPassives(sent)),
        };
        bool? inspectOpen = null;
        bool Open() => inspectOpen ??= InspectOpenOn(unit);
        if (skills.ActivesText != view.AppliedActives)
        {
            ApplyActives(unit, skills, Open());
            view.AppliedActives = skills.ActivesText;
        }
        if (skills.PassivesText != view.AppliedPassives && !Open())
        {
            ApplyPassives(unit, skills.Passives);
            view.AppliedPassives = skills.PassivesText;
        }
    }

    // No skills at all (PlayerSkillShow.None): both halves empty, as a player with none learned sends.
    private static readonly PlayerSkills NoSkills = new(Array.Empty<(string, float)>(), Array.Empty<string>());

    // The skills every character has - opened free with the Basic Skills and the survival tier 1 at creation
    // (the fast panel's own alarm: scr_tier_open("Basic Skills"), the survival tier1's three ico): Craft and
    // Trap Search on every panel from the start, the campfire and butchering with them, Torch Strike and
    // Cauterize Wounds theirs to equip - and no character is without the Sudden Attacks and Halt passives.
    // Left out of the card either way: they are no part of who the player is.
    private static readonly HashSet<string> GenericActives = new()
        { "Craft", "Set_Campfire", "Flaying", "Trap_Search", "Torch_Strike", "Cauterize_Wounds" };
    private static readonly HashSet<string> GenericPassives = new()
        { "o_pass_skill_Sudden_Attacks", "o_pass_skill_halt" };

    // Their actives as this screen shows them: theirs minus the generic ones (GenericActives).
    private static (string, float)[] ShownActives(PlayerSkills? sent)
        => sent == null ? Array.Empty<(string, float)>()
            : sent.Actives.Where(active => !GenericActives.Contains(active.Name)).ToArray();

    // Their open passives as this screen shows them: theirs minus the generic ones (GenericPassives).
    private static string[] ShownPassives(PlayerSkills? sent)
        => sent == null ? Array.Empty<string>()
            : sent.Passives.Where(passive => !GenericPassives.Contains(passive)).ToArray();

    // Their actives on the stand-in: each one's entry made as the game makes an enemy's (scr_create_skill_map, on
    // the stand-in itself - the entry and its place in the active set), then its cooldown put in - the same entry
    // the card's icons hold, so an open card counts down with it. Entries they no longer have go (unless the card
    // is open on the unit - and then they stay in the map, out of the set the card reads next time). The set itself
    // is rewritten in place, as the game holds the array.
    private static void ApplyActives(Instance unit, PlayerSkills skills, bool inspectOpen)
    {
        if (unit.Get("map_skills").AsDsMap is not { Exists: true } map)
            return;
        // (An active with no icon object (o_skill_<name>_ico) would stop the game in the card that makes it -
        // "object <undefined> isn't interactive": left out here as the sender leaves it out (OurPlayer.Skills).)
        var actives = skills.Actives
            .Where(active => Gm.AssetGetIndex("o_skill_" + active.Name.ToLowerInvariant() + "_ico") >= 0)
            .ToArray();
        var wanted = new HashSet<string>();
        foreach (var (name, kd) in actives)
        {
            wanted.Add(name);
            DsMap? entry = map.GetMap(name);
            if (entry == null)
            {
                try { Game.CallScript("scr_create_skill_map", unit, name); }
                catch (GameCallException) { }
                entry = map.GetMap(name);
            }
            if (entry is { } made)
                made["KD"] = kd;
        }
        if (!inspectOpen)
            foreach (GmValue key in map.Keys)
                if (key.Kind == GmKind.String && !wanted.Contains(key.AsString))
                    map.Remove(key);
        var names = actives.Select(active => (GmValue)active.Name).ToArray();
        if (unit.Get("skill_active_set").AsArray is { } set)
        {
            using (set)
            {
                if (set.Length > 0)
                    set.Delete(0, set.Length);
                if (names.Length > 0)
                    set.Push(names);
            }
        }
        else
            unit["skill_active_set"] = GmArray.From(names);
    }

    // Their open passives on the stand-in, made anew whole: the ones on it (the Alda record's, then the last set
    // put on) taken out quietly - instances, their list and their places in its skill sets - and theirs made as
    // the game makes an enemy's passives (scr_create_skill_passive, on the stand-in: the instance owned by it, in
    // its pass_skill list, open, an enemy skill), which is all the card reads of them.
    private static void ApplyPassives(Instance unit, string[] names)
    {
        KillPassiveSkills(unit);
        if (unit.Get("pass_skill").AsDsList is { Exists: true } list)
            list.Clear();
        PruneSkillSets(unit);
        int interactive = Gm.AssetGetIndex("o_guiInteractive");
        foreach (string name in names)
        {
            int obj = Gm.AssetGetIndex(name);
            // (Made through scr_guiCreateInteractive, which stops the game on an object that isn't interactive.)
            if (obj < 0 || (interactive >= 0 && !Gm.ObjectIsAncestor(obj, interactive)))
                continue;
            try { Game.CallScript("scr_create_skill_passive", unit, obj); }
            catch (GameCallException) { }
        }
    }

    // The dead passive ids out of the stand-in's skill sets: the sets hold their instances by id, and a set changed
    // later (scr_enemy_change_skill_set) sets is_open across them - on a dead id the game stops ("Variable set
    // failed is_open", AreaUnits' quiet removals). The actives' names in the sets stay: strings, harmless.
    private static void PruneSkillSets(Instance unit)
    {
        if (unit.Get("skill_sets_map").AsDsMap is not { Exists: true } sets)
            return;
        foreach (GmValue key in sets.Keys)
        {
            if (sets[key].AsArray is not { } entries)
                continue;
            using (entries)
            {
                var kept = new List<GmValue>();
                for (int i = 0; i < entries.Length; i++)
                {
                    GmValue entry = entries[i];
                    bool alive = entry.Kind switch
                    {
                        GmKind.String => true,
                        GmKind.Instance => entry.AsInstance.Exists,
                        GmKind.Real => entry.AsReal >= 0 && Game.CallBuiltin("instance_exists", entry).AsBool,
                        _ => false,
                    };
                    if (alive)
                        kept.Add(entry);
                }
                if (kept.Count == entries.Length)
                    continue;
                entries.Delete(0, entries.Length);
                if (kept.Count > 0)
                    entries.Push(kept.ToArray());
            }
        }
    }

    // Whether the inspection card is open on (or marking) this stand-in: its icons then hold its skill maps and its
    // passive instances, neither of which may be taken from under it (ApplySkills).
    private static bool InspectOpenOn(Instance unit)
    {
        Instance me = unit.Persist();
        if (Instance.Of(Game.Global["unit_inspect_id"]).Persist().Equals(me))
            return true;
        foreach (Instance window in Instances.All(Gm.AssetGetIndex("o_exploreMenu")))
            if (window.Exists && Instance.Of(window.Get("unit")).Persist().Equals(me))
                return true;
        return false;
    }
}
