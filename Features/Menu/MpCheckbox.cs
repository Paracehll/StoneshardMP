using StoneForge;

namespace StoneshardMP.Features.Menu;

// A checkbox of the MP tab: a child of the game's o_checkbox (which draws it and toggles "selected" on click).
// Which setting it is: its mp_key, set when the tab builds it; clicked, it writes the new state to that setting.
public sealed class MpCheckbox : GameObject
{
    private readonly MpSettings _settings;

    public MpCheckbox(MpSettings settings) : base("mp_checkbox", "o_checkbox") => _settings = settings;

    protected override void OnUserEvent(Instance self, int userEvent)
    {
        // The parent's Other 10 has already toggled selected by the time this runs.
        if (userEvent != 0)
            return;
        bool value = self.Get("selected").AsBool;
        switch (self.Get("mp_key").AsString)
        {
            case "showNames": _settings.ShowNames.Value = value; break;
            case "partyFrames": _settings.PartyFrames.Value = value; break;
            case "nameplateEnabled": _settings.NameplateEnabled.Value = value; break;
            case "showOtherPlayersLogs": _settings.ShowOtherPlayersLogs.Value = value; break;
        }
    }
}
