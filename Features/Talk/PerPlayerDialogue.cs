using System;
using System.Linq;
using StoneForge;

namespace StoneshardMP.Features.Talk;

// Conversations on the whitelist are each player's own, where the game's rule is one talker and the others listen:
// "Npc->what for" below. Everyone can be in one with the same NPC at once - their own window, their own answers -
// and the flags the dialogue sets (Dialogue_Complete) stay each player's own: not shared as the game marks them
// (QuestSync), not copied from the host's save when they join (JoinSave). So everyone gets the conversation's first
// run, with what it gives.
// - The Osbrook sergeant's starting gear: its welcome dialogue hands out a weapon once, by its first-talk flag - a
//   flag shared or copied takes every later player straight to the greeting hub, weaponless.
public static class PerPlayerDialogue
{
    // Root: the dialogue's root fragment - the id its window carries (dialog_id's RootFragment) and the tail of the
    // first-talk flag the game sets for it (Dialogue_FirstTalk_<root>). Flags: the Dialogue_Complete keys it writes
    // that carry its name (its own fragments' prefix). Label: what the conversation is for, as "Npc->what for".
    private readonly record struct Entry(string Root, string Flags, string Label);

    private static readonly Entry[] Entries =
    {
        new("osbrook_sergeant", "sergeant_", "Osbrook Sergeant->Starting Gear"),
    };

    private const string FirstTalk = "Dialogue_FirstTalk_";

    // Whether our game is in one of these conversations right now (TalkSync keeps it current): while it is, every
    // flag the game marks as said is that conversation's, named after it or not - its fragments' names don't all
    // carry it (the sergeant's weapon_choice, hub, trade...).
    private static bool _ours;

    /// <summary>Whether a conversation starting (scr_dialogue_start's arguments: its id as a struct with a
    /// RootFragment member, or the root's name as a string) is one every player can have on their own.</summary>
    public static bool Allows(GmValue[] args) => RootOfArgs(args) != null;

    /// <summary>Whether a dialogue window showing (the panel) is one of them.</summary>
    public static bool Allows(Instance panel) => panel.Exists && RootOf(panel.Get("dialog_id")) != null;

    /// <summary>Whether a Dialogue_Complete flag is one of a whitelisted conversation's: the first-talk flag the game
    /// sets for it, or one of its own fragments by name.</summary>
    public static bool Claims(string? flag)
    {
        if (flag == null || flag.Length == 0)
            return false;
        if (flag.StartsWith(FirstTalk, StringComparison.Ordinal) && Entries.Any(e => e.Root == flag[FirstTalk.Length..]))
            return true;
        return Entries.Any(e => flag.StartsWith(e.Flags, StringComparison.Ordinal));
    }

    /// <summary>Our game is starting a whitelisted conversation (TalkSync, as it starts): the flags the game marks in
    /// it stay ours, from before its window is up to find.</summary>
    public static void NoteStarted(GmValue[] args) => _ours = RootOfArgs(args) != null;

    /// <summary>Whether our game's window is one of them (TalkSync, as its windows change): the flags the game marks
    /// now stay ours - or, with none, nothing more does.</summary>
    public static void Keep(bool ours) => _ours = ours;

    /// <summary>Whether the game is marking flags for a whitelisted conversation of ours now (QuestSync: keep them).</summary>
    public static bool MarkingOurs => _ours;

    /// <summary>We left the world (TalkSync.Clear): nothing of ours is up anymore.</summary>
    public static void Forget() => _ours = false;

    // The conversation's root a start's arguments carry, if it's one of the whitelist's - null if they say no such id.
    private static string? RootOfArgs(GmValue[] args)
    {
        foreach (GmValue arg in args)
        {
            string? root = RootOf(arg);
            if (root != null)
                return root;
        }
        return null;
    }

    // The conversation's root a dialogue id is of, if it's one of the whitelist's - the id as the game carries it: a
    // struct with a RootFragment member, or the root's name as a string. Null if it isn't one of the whitelist's.
    private static string? RootOf(GmValue id)
    {
        if (id.Kind == GmKind.String)
            return OfEntry(id.AsString);
        if (id.Kind == GmKind.Struct && id.AsStruct is { } dialog
            && dialog["RootFragment"] is { Kind: GmKind.String } root)
            return OfEntry(root.AsString);
        return null;
    }

    private static string? OfEntry(string? root) => root != null && Entries.Any(e => e.Root == root) ? root : null;
}
