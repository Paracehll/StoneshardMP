using System.Linq;
using StoneForge;

// The game marks a unit for Shift-click inspection and offers Explore on its right-click menu only when
// is_allow_actions() says the player is free. In a shared round, that says "busy" all the time it isn't our turn
// (TurnRounds), so waiting players couldn't look at anyone. Inspecting spends no turn: hold the gate open for just
// the game's cursor and menu code, and strip that menu down to Explore - talking, trading or attacking from it
// would take the turn that belongs to someone else.
[assembly: HookScript(nameof(Scripts.scr_cursorInteractionSpriteUpdate))]
[assembly: HookScript(nameof(Scripts.scr_create_context_menu))]

namespace StoneshardMP.Features.Rounds;

public sealed class InspectInRound
{
    private const string Explore = "Explore";
    private readonly TurnRounds _rounds;

    public InspectInRound(ModContext context, TurnRounds rounds)
    {
        _rounds = rounds;
        // (The cursor clears and sets unit_inspect_id; the game skips enemies in battle when actions are disallowed.)
        Scripts.scr_cursorInteractionSpriteUpdate.Before(context, _ =>
        {
            _rounds.HoldInspect(true);
            return false;
        });
        Scripts.scr_cursorInteractionSpriteUpdate.After(context, _ => _rounds.HoldInspect(false));

        // (Right-click: both units build their menu behind the same gate, inside the event itself.)
        context.OnCode("gml_Object_o_enemy_Mouse_5", before: (_, _) =>
        {
            _rounds.HoldInspect(true);
            return false;
        }, after: (_, _) => _rounds.HoldInspect(false));
        context.OnCode("gml_Object_o_NPC_Mouse_5", before: (_, _) =>
        {
            _rounds.HoldInspect(true);
            return false;
        }, after: (_, _) => _rounds.HoldInspect(false));

        // Only Explore while we wait. The game leaves an empty argument out of the menu (case "": break).
        Scripts.scr_create_context_menu.Before(context, call =>
        {
            if (_rounds.GateShut && call.Args.Any(arg => arg.AsString == Explore))
                for (int i = 0; i < call.Args.Length; i++)
                    if (call.Args[i].AsString != Explore)
                        call.Args[i] = "";
            return false;
        });
    }
}
