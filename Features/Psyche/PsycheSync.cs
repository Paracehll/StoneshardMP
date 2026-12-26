using System;
using System.Collections.Generic;
using StoneForge;
using StoneshardMP.Features.Players;

namespace StoneshardMP.Features.Psyche;

// The psyche's enemy counts, made each player's own: what daunts you is what fights YOU, not what fights the player
// beside you. The psyche counts the enemies around the player with `with (o_enemy)` - visible and scr_isMobAgred - to
// accumulate its triggers (TrigHighHP, TrigLowHP, TrigNoEnemies: which of its states - Heroism, Panic, Anxiety,
// Irrationality and the rest - gather towards firing), and its states count the same way for their own worth: Panic's
// upkeep takes a point of morale per enemy each turn (and gives one back per enemy for a turn skipped under it),
// Heroism's stage is the count. A stand-in of another player is an o_enemy child to the game, and shows the state its
// player is in - "attack" while they fight - so one player taking a hit read as a fresh aggroed enemy in every game
// there: everyone's triggers wound up off each other's fights, the draining states (Panic, Anxiety, Irrationality...)
// fired for all, Panic's own drain counted the team, and no calm state (Optimism and its kind) could gather while a
// teammate was in combat. The counts see none of the stand-ins now - each is unseen for the event that counts (its
// `visible` is the loop's first ask), and back once it ends - so every player's morale and sanity change on their own.
// Single-player has no stand-ins: nothing is hidden, nothing changes.
public sealed class PsycheSync
{
    // Where the psyche counts enemies: the player's per-turn recompute (its triggers accumulate here), Panic's - its
    // stats at its making, its refresh, each turn's upkeep, and the turn skipped under it - and Heroism's, whose stage
    // is the count, at its making, refresh and each turn. (The states' count functions are made in their Create and
    // called from these events alone.)
    private static readonly string[] Counts =
    {
        "gml_Object_o_player_Other_12",
        "gml_Object_o_state_panic_Create_0", "gml_Object_o_state_panic_Other_10",
        "gml_Object_o_state_panic_Alarm_2", "gml_Object_o_state_panic_Other_14",
        "gml_Object_o_state_heroism_Create_0", "gml_Object_o_state_heroism_Other_10",
        "gml_Object_o_state_heroism_Alarm_2",
    };

    private readonly PlayerManager _players;
    private readonly Func<bool> _inSharedWorld;
    private readonly List<Instance> _hidden = new();
    private int _depth;
    private long _hiddenAt;

    public PsycheSync(ModContext context, PlayerManager players, Func<bool> inSharedWorld)
    {
        _players = players;
        _inSharedWorld = inSharedWorld;
        foreach (string count in Counts)
            context.OnCode(count, before: (_, _) => Hide(), after: (_, _) => Restore());
    }

    // The stand-ins out of the count: each goes unseen for the event and back after it. A state made inside the
    // player's recompute nests one count in another - the inner one finds them already out, and the outer's restore
    // waits for its own end.
    private bool Hide()
    {
        if (!_inSharedWorld() || !Gm.InGame || _players.ObjectIndex < 0)
            return false;
        if (_depth++ > 0)
            return false;
        foreach (Instance standIn in Instances.All(_players.ObjectIndex))
        {
            if (standIn.IsNone || !standIn.Exists || !standIn.Get("visible").AsBool)
                continue;
            standIn["visible"] = false;
            _hidden.Add(standIn);
        }
        if (_hidden.Count > 0)
            _hiddenAt = Environment.TickCount64;
        return false;
    }

    private void Restore()
    {
        if (_depth == 0 || --_depth > 0)
            return;
        Show();
    }

    // An event whose end never came (its code stopped) leaves nobody invisible past the frame: a count's whole
    // before, code and after run inside one frame, so anything still hidden a while later is ours to take back.
    public void Tick()
    {
        if (_hidden.Count > 0 && Environment.TickCount64 - _hiddenAt > 250)
        {
            _depth = 0;
            Show();
        }
    }

    public void Clear()
    {
        _depth = 0;
        Show();
    }

    private void Show()
    {
        foreach (Instance standIn in _hidden)
            if (!standIn.IsNone && standIn.Exists)
                standIn["visible"] = true;
        _hidden.Clear();
    }
}
