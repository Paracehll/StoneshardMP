using System;
using StoneForge;
using StoneshardMP.Net;

namespace StoneshardMP.Features.Party;

// The menu a right-click on a party frame opens (PartyFrame, PartyFrames): one Delete option in the game's own
// frame, at the mouse. Shown as a screen overlay - drawn last, given the mouse first - and shut by a click off it
// or Escape. What Delete does is PartyFrames' (a player with no word from them is cleared from the game; one in the
// world only loses their instance here); its hint here says which, as they stand.
internal sealed class PartyFrameMenu : UIElement
{
    private const double Pad = 4, ButtonWidth = 110, ButtonHeight = 26;

    private readonly ModLocalization _texts;
    private readonly UIButton _delete;
    private readonly Action _closed;

    public PartyFrameMenu(ModLocalization texts, Action<RemotePlayer> onDelete, Action onClose)
    {
        _texts = texts;
        _closed = onClose;
        Width = ButtonWidth + Pad * 2;
        Height = ButtonHeight + Pad * 2;
        _delete = Add(new UIButton("", Pad, Pad, ButtonWidth, ButtonHeight));
        _delete.Clicked += _ =>
        {
            if (Player is { } player)
                onDelete(player);
        };
    }

    /// <summary>Whose menu this is (null: shut).</summary>
    public RemotePlayer? Player { get; private set; }

    /// <summary>Theirs now, and what Delete would do (asked again while it's open: a state may have come in).</summary>
    public void ShowFor(RemotePlayer player, string hover)
    {
        Player = player;
        _delete.Text = _texts.Get("party.frame.delete");
        _delete.Tooltip = hover;
    }

    /// <summary>Nobody's: the menu is shutting.</summary>
    public void ClearPlayer() => Player = null;

    protected override void OnUpdate(double deltaTime)
    {
        // (A click off the menu - the button's own area included in Contains - or Escape: shut, nothing done. A click
        // on the frame that opened it is a right-click again, PartyFrames' toggle, not this left-press one.)
        if (Keyboard.Pressed(Keyboard.Escape)
            || (Mouse.Pressed(Mouse.Left) && !Contains(Mouse.X, Mouse.Y)))
            _closed();
    }

    protected override void OnDraw(double x, double y) => Draw.Frame(x, y, Width, Height);
}
