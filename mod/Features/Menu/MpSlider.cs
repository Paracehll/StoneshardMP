using StoneForge;

namespace StoneshardMP.Features.Menu;

// A slider of the MP tab: a child of the game's o_slider, with its knob (s_music_slide). Which setting it is:
// its mp_key, set when the tab builds it. Dragged, the parent's Other 11 recomputes "value", then this writes it
// to the setting and shows it at the slider's right (the bar's o_music_bar Draw draws valueRight).
public sealed class MpSlider : GameObject
{
    private readonly MpSettings _settings;

    public MpSlider(MpSettings settings) : base("mp_slider", "o_slider")
    {
        _settings = settings;
        Sprite = "s_music_slide";
    }

    protected override void OnUserEvent(Instance self, int userEvent)
    {
        if (userEvent != 1)
            return;

        string key = self.Get("mp_key").AsString;
        double value = self.Get("value").AsReal;
        switch (key)
        {
            case "maxPlayers": _settings.MaxPlayers.Value = value; break;
            case "nameplateSize": _settings.NameplateSize.Value = value; break;
            case "nameplateAlpha": _settings.NameplateAlpha.Value = value; break;
            default: return;
        }

        var bar = self.Get("guiParent").AsInstance;
        if (bar.IsNone || !bar.Exists)
            return;
        bar.Set("valueLeftDraw", false);
        bar.Set("valueRightDraw", true);
        bar.Set("valueRight", key switch
        {
            "maxPlayers" => $"{value:0}",
            "nameplateSize" => $"{value:0.0}x",
            _ => $"{value:0%}",
        });
    }
}
