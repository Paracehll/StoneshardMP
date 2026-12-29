using System;
using System.Collections.Generic;
using System.Linq;
using StoneForge;
using StoneshardMP.Features.Players;

// (Dev capture on the dialogue's money check - the caravan talk's pay option's gate: every scr_dialogue_check_money
// made with a dialogue window up, what it was asked and what it answered, with where every gold stack and moneybag
// sat and by whom it was owned when it did - said to the dev log. The audit button's snapshot is taken apart from the
// talk; this catches the check in the act, with the world as the talk saw it - and a talk's line says whether the
// check was made at all.)
// (And the option list itself: the buttons the game asks for, once a talk has worked out what to offer. The money
// check says the pay gate answered yes; this says whether the pay option was among what the talk then offered - so a
// missing option is told apart from a missing gate. The talk's own option builder isn't a script the game makes
// hookable, and neither is the condition's evaluator, so the button list - the builder's work, handed to the renderer
// - is the closest witness there is.)
[assembly: HookScript(nameof(Scripts.scr_dialogue_check_money))]
[assembly: HookScript(nameof(Scripts.dialogue_create_option_buttons))]

namespace StoneshardMP.Features.Dev;

// The money check's capture, armed with the dev tools: a talk's condition is made with o_dialogue in hand, so a check
// made with a dialogue window up is a talk's - said one line each, nothing of the game's disturbed should the line
// fail. (The game's own flow has its try around a talk's advance - a line that threw would crash the talk it was
// taken in.)
public sealed class GoldCheckCapture
{
    public GoldCheckCapture(ModContext context)
    {
        Scripts.scr_dialogue_check_money.After(context, Caught);
        Scripts.dialogue_create_option_buttons.Before(context, OptionsSeen);
    }

    private void Caught(ScriptCall call)
    {
        try
        {
            if (!Gm.InGame || !Instances.All(GameObjectId.o_dialogue).Any())
                return;
            string asked = call.Args.Length > 0 ? Describe(call.Args[0]) : "(nothing)";
            string said = call.Result.IsUndefined
                ? "said nothing (undefined - a talk skips its option as on a no)"
                : call.Result.AsBool ? "yes" : "NO";
            // (The whole-gold walk only for the answer that isn't yes - the case worth its look; a yes says its
            // line alone, cheap, however often the checks come.)
            DevLog.Add(call.Result.AsBool
                ? $"Gold capture: money check({asked}) yes"
                : $"Gold capture: money check({asked}) {said} - {Snapshot()}");
        }
        catch (Exception e)
        {
            DevLog.Add($"Gold capture: the line failed: {e.Message}");
        }
    }

    // The option list itself, seen before the renderer sorts and filters it - what the talk's builder handed over.
    // One line says what was offered, each fragment in order, and whether the pay or the wait option was among it:
    // so a missing pay option is told apart from a missing gate. Returns false, the call goes on untouched - this
    // watches, it does not change what the talk offers. (No o_dialogue gate: the witness is the point, and a talk's
    // button list is only ever built with a talk under way - better one line too many than the one that's missed.)
    private bool OptionsSeen(ScriptCall call)
    {
        try
        {
            if (call.Args.Length == 0 || call.Args[0].Kind != GmKind.Array || call.Args[0].AsArray is not { } options)
                return false;
            var names = new List<string>();
            bool pay = false, wait = false;
            foreach (GmValue element in options)
            {
                string name = Describe(element);
                names.Add(name);
                if (name.Contains("A03a"))
                    pay = true;
                if (name.Contains("A03b"))
                    wait = true;
            }
            DevLog.Add($"Gold capture: offered {names.Count} option(s): [{string.Join(", ", names)}]"
                + $" - pay(A03a)={(pay ? "yes" : "NO")}, wait(A03b)={(wait ? "yes" : "NO")}.");
        }
        catch (Exception e)
        {
            DevLog.Add($"Gold capture: the option list's line failed: {e.Message}");
        }
        return false;
    }

    // An amount as asked: the number, a name, or what it was.
    private static string Describe(GmValue value) => value.Kind switch
    {
        GmKind.Real => ((int)value.AsReal).ToString(),
        GmKind.String => value.AsString,
        GmKind.Bool => value.AsBool ? "true" : "false",
        _ => value.IsUndefined ? "undefined" : value.ToString(),
    };

    // Where every gold stack and moneybag sits now, by its owner, and the HUD's caches - what the game's count reads
    // of the items and what it shows.
    private static string Snapshot()
    {
        var loose = new Dictionary<string, int>();
        var bags = new Dictionary<string, int>();
        int looseStacks = 0, looseTotal = 0, bagCount = 0, bagsOpen = 0, bagTotal = 0;
        // (-3: GameMaker's all - a gold stack or a bag is an instance wherever it sits, carried or packed.)
        foreach (Instance instance in Instances.All(-3))
        {
            string name = Gm.ObjectGetName(instance.Get("object_index").AsInt);
            if (name != "o_inv_gold" && !name.Contains("moneybag"))
                continue;
            Instance owner = Instance.Of(instance.Get("owner"));
            string ownerName = owner.Exists ? Gm.ObjectGetName(owner.Get("object_index").AsInt) : "(no owner)";
            if (name == "o_inv_gold")
            {
                int stack = instance.Get("stack") is { Kind: GmKind.Real } s ? (int)s.AsReal : 0;
                looseStacks++;
                looseTotal += stack;
                loose[ownerName] = loose.GetValueOrDefault(ownerName) + stack;
            }
            else
            {
                bagCount++;
                if (instance.Get("is_open").AsBool)
                    bagsOpen++;
                int stack = instance.Get("data").AsDsMap is { } data && data["Stack"].Kind == GmKind.Real ? (int)data["Stack"].AsReal : 0;
                bagTotal += stack;
                bags[ownerName] = bags.GetValueOrDefault(ownerName) + stack;
            }
        }
        double goldCache = 0, allMoney = 0;
        Instance player = OurPlayer.Instance;
        if (player.Exists)
        {
            goldCache = player.Get("gold").AsReal;
            allMoney = player.Get("all_money").AsReal;
        }
        return $"loose {looseStacks} stack(s) {looseTotal} total by owner: {ByOwner(loose)}; bags {bagCount}"
            + $" ({bagsOpen} open) {bagTotal} total by owner: {ByOwner(bags)}; HUD gold={goldCache:0.##}, all_money={allMoney:0.##}.";
    }

    // Gold by owner, richest first.
    private static string ByOwner(Dictionary<string, int> byOwner)
        => byOwner.Count == 0 ? "none" : string.Join(", ", byOwner.OrderByDescending(pair => pair.Value).Select(pair => $"{pair.Key}={pair.Value}"));
}