using System;
using System.Collections.Generic;
using System.Linq;
using StoneForge;
using StoneshardMP.Features.Players;
using StoneshardMP.Net;

namespace StoneshardMP.Features.Torches;

// Dungeon wall torches (o_torches) where players are together. One is unlit, lit, or taken - its look (sprite_index:
// the game's s_torch, s_torch_lit, s_torch_handler) - and every change to it runs through the torch's own state
// machine (its user event 11, o_torches_Other_21): lighting it, putting it out, taking it off the wall, hanging one
// from a pocket. A change by a player - or a room's torches as it loads - is sent to the others there at once
// (TorchPacket), whose torch runs the game's own state machine to the same look (its user event 11 again: the
// flame, its sound and light made and unmade the game's way). Torches are matched by object and position, as doors
// are: every game builds the same place alike. When players come together, the place's first player (the host if
// it's there, else the lowest slot) sends each of its torches as it first sees it, and the others' are made to
// match. A torch off screen when its change comes gets it when it's next on. The torches a player carries
// (o_inv_torches) and the ones lying on the ground (o_loot_torches) are items - each player's own, or the place's
// loot (LootSync) - not these.
public sealed class TorchSync
{
    // (Every this many frames.)
    private const int Interval = 6;

    // A wall torch's looks, as the game's state machine knows them - o_torches_Other_21 switches on these very
    // sprite indices (12289 lit, 15051 unlit, 16426 the holder a taken torch leaves).
    private const byte Unlit = 0;
    private const byte Lit = 1;
    private const byte Taken = 2;
    // A sprite that's none of the three: not one of these to keep or say.
    private const byte Unknown = 255;

    private readonly ModContext _context;
    private readonly Session _session;
    private readonly Func<bool> _inSharedWorld;
    private int _frame;
    // The place we're keeping, and who else was there; the torches seen since (as each last was); changes kept for
    // torches that weren't on screen; whether we're making one as another game said (not a change of ours to send).
    private string? _place;
    private string _others = "";
    private readonly Dictionary<string, byte> _known = new();
    private readonly Dictionary<string, byte> _pending = new();
    private bool _applying;
    // The game's assets the sync goes by - the torches' object and its three looks' sprites - resolved once it has
    // them (-1 till then).
    private int _torchObject = -1;
    private int _unlitSprite = -1;
    private int _litSprite = -1;
    private int _takenSprite = -1;

    public TorchSync(ModContext context, Session session, Func<bool> inSharedWorld)
    {
        _context = context;
        _session = session;
        _inSharedWorld = inSharedWorld;
        session.On<TorchPacket>(Receive);
        // Every change of a wall torch - lit, put out, taken, hung - runs through its state machine (user event 11):
        // read its look once the run is done.
        context.OnCode("gml_Object_o_torches_Other_21", after: (torch, _) => Changed(torch));
    }

    public void Clear()
    {
        _place = null;
        _others = "";
        _known.Clear();
        _pending.Clear();
    }

    public void Tick()
    {
        string? place = OurPlayer.State()?.Place;
        var here = OthersHere(place);
        if (!_session.Connected || !_inSharedWorld() || !Gm.InGame || place == null || here.Count == 0 || Rooms.IsChanging)
        {
            if (_place != null)
                Clear();
            return;
        }
        // (A new place, or someone's come: everyone notes their torches afresh, and the first here sends all of theirs.)
        string others = string.Join(",", here);
        bool fresh = place != _place || others != _others;
        if (fresh)
        {
            _place = place;
            _others = others;
            _known.Clear();
            _pending.Clear();
        }
        else if (++_frame % Interval != 0)
            return;
        ResolveAssets();
        if (_torchObject < 0)
            return;
        bool first = _session.Slot < here[0];
        int sent = 0;
        foreach (Instance torch in Instances.All(_torchObject))
        {
            string key = KeyOf(torch);
            if (_pending.Remove(key, out byte wanted))
            {
                _known[key] = wanted;
                Apply(torch, wanted);
                continue;
            }
            if (_known.ContainsKey(key))
                continue;
            // (A torch we've only just seen: the first here says how it is. A change after: Changed.)
            byte state = StateOf(torch);
            if (state == Unknown)
                continue;
            _known[key] = state;
            if (first)
            {
                _session.Send(new TorchPacket(place, key, state));
                sent++;
            }
        }
        if (fresh && first && sent > 0)
            _context.Log($"Torches here: sent all {sent} to the others");
    }

    // A wall torch here changed - lit, put out, taken: to the others, unless it's another game's change we're making,
    // or one we've not noted yet (as a room's torches are as it loads: noted here, and said by the first here if
    // it's us).
    private void Changed(Instance torch)
    {
        if (_applying || _place == null || torch.IsNone || OurPlayer.State()?.Place != _place)
            return;
        string key = KeyOf(torch);
        byte state = StateOf(torch);
        if (state == Unknown)
            return;
        if (!_known.TryGetValue(key, out byte was))
        {
            _known[key] = state;
            var here = OthersHere(_place);
            if (here.Count > 0 && _session.Slot < here[0])
                _session.Send(new TorchPacket(_place, key, state));
            return;
        }
        if (was == state)
            return;
        _known[key] = state;
        _session.Send(new TorchPacket(_place, key, state));
        _context.Log($"{key} {(state == Lit ? "lit" : state == Taken ? "taken" : "put out")}: said");
    }

    private void Receive(RemotePlayer from, TorchPacket torch)
    {
        if (torch.State > Taken || !Gm.InGame || OurPlayer.State()?.Place != torch.Place)
            return;
        // (As it is now counts as known: not sent back.)
        _known[torch.Key] = torch.State;
        ResolveAssets();
        Instance found = default;
        if (_torchObject >= 0)
            found = Instances.All(_torchObject).FirstOrDefault(t => KeyOf(t) == torch.Key);
        if (found.IsNone)
            _pending[torch.Key] = torch.State;
        else
            Apply(found, torch.State);
    }

    // The torch made to another game's look: its own state machine run to it - user event 11, as the game runs it
    // for its own (the flame's sprite, its sound and light, the holder's emptiness, all the game's way) - with
    // nothing logged and no turn skipped: the change was made and said where it happened.
    private void Apply(Instance torch, byte state)
    {
        int next = state == Lit ? _litSprite : state == Taken ? _takenSprite : _unlitSprite;
        if (next < 0 || torch.Get("sprite_index").AsInt == next)
            return;
        _applying = true;
        try
        {
            torch.Set("sprite_index_next", next);
            torch.Set("actions_log_next", "N/A");
            torch.Set("skip_turn_next", false);
            Game.CallBuiltinAs("event_user", torch, torch, 11);
        }
        finally
        {
            _applying = false;
        }
    }

    // A torch's look now (Unknown: a sprite that's none of the three).
    private byte StateOf(Instance torch)
    {
        ResolveAssets();
        int sprite = torch.Get("sprite_index").AsInt;
        return sprite == _litSprite ? Lit : sprite == _unlitSprite ? Unlit : sprite == _takenSprite ? Taken : Unknown;
    }

    private void ResolveAssets()
    {
        if (_torchObject < 0)
            _torchObject = Gm.AssetGetIndex("o_torches");
        if (_unlitSprite < 0)
            _unlitSprite = Gm.AssetGetIndex("s_torch");
        if (_litSprite < 0)
            _litSprite = Gm.AssetGetIndex("s_torch_lit");
        if (_takenSprite < 0)
            _takenSprite = Gm.AssetGetIndex("s_torch_handler");
    }

    // The slots of the others in the place (lowest first) - none where we're not together with anyone.
    private List<int> OthersHere(string? place) => place == null
        ? new List<int>()
        : _session.Players.Where(p => p.State?.Place == place).Select(p => p.Slot).OrderBy(s => s).ToList();

    // A torch's key: its object and position - the same torch in every game, which build the place alike.
    private static string KeyOf(Instance torch)
        => $"{Gm.ObjectGetName(torch.Get("object_index").AsInt)}_{Math.Floor(torch.Get("x").AsReal)}_{Math.Floor(torch.Get("y").AsReal)}";
}