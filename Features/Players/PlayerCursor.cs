using StoneForge;

// The mouse cursor over another player's stand-in, made to read as the game reads any unit under it. A stand-in is
// an o_enemy child carrying is_player_enemy, so the game's enemy cursor callback hands back the attack cursor for it
// whatever the mode - an attack it couldn't make (CombatSync's click gate decides that, not the cursor). In the
// game's attack-select mode with the host's "Allow teamkill" on (PlayerManager.MayAttackPlayers), the attack cursor
// is the truth and stays - but it takes the attack-player colour, not the sprite's own red, as the stand-in's
// highlight does (PlayerManager.Draw). Out of the mode, or teamkill off, the attack cursor is a lie: the caller's
// own cursor stands instead - the plain pointer, as over any unit nothing may be done to. The inspect magnifier the
// same callback can choose (Shift-hover, KO) is never touched: it marked the unit for it.
//
// The tint goes over both ways the game draws its cursor: drawn on the GUI (the video setting's native cursor off -
// and StoneForge has the game draw it again over the mods' Draw GUI pass, which runs this hook once more, so the
// colour lands on top of everything), or given to the window as the native cursor sprite (the setting on) - that
// one takes the colour as a parameter, and is put back to the game's white once the stand-in is out from under.
[assembly: HookScript(nameof(Scripts.scr_cursor_get_sprite))]
[assembly: HookScript(nameof(Scripts.draw_cursor_on_gui))]
[assembly: HookScript(nameof(Scripts.scr_cursorUpdate))]

namespace StoneshardMP.Features.Players;

public sealed class PlayerCursor
{
    // The game's inspect magnifier (the enemy cursor callback's Shift-hover / KO pick), the white the game gives
    // the native cursor sprite, and the plain pointer (the one the game sets without a sprite, by its own reset).
    private const int InspectCursor = 6357, NativeWhite = 0xFFFFFF, PlainCursor = 2123;

    private readonly PlayerManager _players;
    // Whether the native cursor sprite is ours to have tinted right now: once it is, it's ours to put back.
    private bool _nativeTinted;

    public PlayerCursor(ModContext context, PlayerManager players)
    {
        _players = players;
        // (The caller's second argument is the cursor it fell back on - what the game shows when the callback
        // declines. The magnifier stands; anything else the callback chose for a stand-in we may not attack is
        // the attack cursor, and the caller's own takes its place.)
        Scripts.scr_cursor_get_sprite.After(context, call =>
        {
            if (!Gm.InGame || _players.MayAttackPlayers || call.Args.Length < 2)
                return;
            if (!_players.IsStandIn(Instance.Of(call.Args[0])) || call.Args[1].IsUndefined)
                return;
            if (call.Result.Kind == GmKind.Real && call.Result.AsInt == InspectCursor)
                return;
            call.Result = call.Args[1];
        });
        // (Over the cursor just drawn on the GUI: the game's own solid fill - the sprite, whole, in one colour.)
        Scripts.draw_cursor_on_gui.After(context, call => TintDrawn(call));
        Scripts.scr_cursorUpdate.After(context, call => TintNative(call));
    }

    // Whether the cursor is over a stand-in an attack may land on right now (the tint's condition; PlayerManager
    // shows the highlight under the same one).
    private bool TintWanted()
    {
        if (!Gm.InGame || !_players.MayAttackPlayers)
            return false;
        return _players.IsStandIn(Instance.Of(Game.CallScript("scr_cursor_get_pointed_instance", default)));
    }

    // The GUI-drawn cursor: the game drew it white; the same sprite again, solid in the attack-player colour,
    // covers it. The game calls this with no arguments for the plain cursor (its globals hold the sprite) and
    // with the sprite and frame for the floor-target one - either way the magnifier is left white.
    private void TintDrawn(ScriptCall call)
    {
        GmValue sprite = call.Args.Length > 0 ? call.Args[0] : Game.Global["cursor"];
        if (!TintWanted() || sprite.AsInt == InspectCursor)
            return;
        GmValue frame = call.Args.Length > 1 ? call.Args[1] : Game.Global["cursorIndex"];
        Game.CallScript("scr_drawSpriteSolid", default, sprite, frame,
            Game.CallBuiltin("device_mouse_x_to_gui", 0), Game.CallBuiltin("device_mouse_y_to_gui", 0),
            Game.Global["cursorScale"], Game.Global["cursorScale"], 0, _players.AttackPlayerColor, 1, 1);
    }

    // The native cursor sprite: the game hands it to the window white, and only when the sprite changed - so a
    // hover that moves from an enemy to a stand-in without changing the sprite keeps the old colour. Ours goes on
    // every frame the stand-in is under the cursor in the mode (also over whatever the game reset meanwhile), and
    // the game's white goes back the frame it isn't: the plain pointer by the game's own reset, the sprite by the
    // same call in white. The magnifier is left to the game. (The game's script leaves the sprite and frame in its
    // globals whatever it was given - read them there. The two setters are the game's own functions, not builtins:
    // Scripts has them, CallBuiltin doesn't.)
    private void TintNative(ScriptCall call)
    {
        if (!Game.Global["nativeCursor"].AsBool)
        {
            _nativeTinted = false;
            return;
        }
        GmValue sprite = Game.Global["cursor"];
        bool wanted = TintWanted() && sprite.AsInt != InspectCursor;
        if (wanted == _nativeTinted && !wanted)
            return;
        if (!wanted && sprite.AsInt == PlainCursor)
            Scripts.window_set_cursor_normal.Call(null);
        else
            Scripts.window_set_cursor_sprite_ext.Call(null, sprite, Game.Global["cursorIndex"],
                Game.Global["cursorScale"], Game.Global["cursorScale"],
                wanted ? _players.AttackPlayerColor : NativeWhite, 1);
        _nativeTinted = wanted;
    }
}
