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
        HookMenu(context, "gml_Object_o_enemy_Mouse_5");
        HookMenu(context, "gml_Object_o_NPC_Mouse_5");
        // Another player's stand-in inherits these events from o_enemy; hook its generated events too, so the menu
        // opens even if StoneForge routes a child's event to its own script rather than through the parent's.
        string player = $"gml_Object_{players.ObjectName}";
        HookMenu(context, $"{player}_Mouse_5");
        // (Shift-click on a stand-in: its generated Mouse_4 calls event_inherited(), which opens the inspect card. Only
        // that - teamkill on, the very same event carries the click-attack too, and holding the gate open for it would
        // let a blow land outside our turn. The game marks the card to open before the click - the cursor's shift or
        // KO hover sets unit_inspect_id - so an attack click leaves the gate to the round, as any action's.)
        context.OnCode($"{player}_Mouse_4", before: (self, _) =>
        {
            if (Instance.Of(Game.Global["unit_inspect_id"]).Equals(self))
                Hold();
            return false;
        }, after: (_, _) => Release());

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
