using StoneForge;

namespace StoneshardMP.Features.Menu;

// A minimal slider that syncs the drag value back to settings.
// The slider display (knob position, bar text) is handled by MpTab.Build; this only writes the changed value.
public sealed class MpSlider : GameObject
{
    private readonly MpSettings _settings;

    public MpSlider(MpSettings settings) : base("mp_slider", "o_slider") => _settings = settings;

    protected override void OnUserEvent(Instance self, int userEvent)
    {
        if (userEvent != 1)
            return;

        // The slider value has been updated by the game (via user event 1 from Other 11 or drag)
        string key = self.Get("mp_key").AsString;
        if (key.Length == 0)
            return;

        double value = self.Get("value").AsReal;

        switch (key)
        {
            case "maxPlayers":
                _settings.MaxPlayers.Value = value;
                break;
            case "nameplateSize":
                _settings.NameplateSize.Value = value;
                break;
            case "nameplateAlpha":
                _settings.NameplateAlpha.Value = value;
                break;
        }
    }
}