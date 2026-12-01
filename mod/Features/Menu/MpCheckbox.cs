using StoneForge;

namespace StoneshardMP.Features.Menu;

// A minimal checkbox that syncs the toggle state to settings.
// The checkbox display is handled by the game's o_checkbox; this writes the clicked value.
public sealed class MpCheckbox : GameObject
{
    private readonly MpSettings _settings;

    public MpCheckbox(MpSettings settings) : base("mp_checkbox", "o_checkbox") => _settings = settings;

    protected override void OnUserEvent(Instance self, int userEvent)
    {
        // The game's o_checkbox toggles "selected" on click, then fires user event 0
        if (userEvent != 0)
            return;

        string key = self.Get("mp_key").AsString;
        bool value = self.Get("selected").AsBool;

        switch (key)
        {
            case "showNames":
                _settings.ShowNames.Value = value;
                break;
            case "partyFrames":
                _settings.PartyFrames.Value = value;
                break;
            case "nameplateEnabled":
                _settings.NameplateEnabled.Value = value;
                break;
            case "showOtherPlayersLogs":
                _settings.ShowOtherPlayersLogs.Value = value;
                break;
        }
    }
}