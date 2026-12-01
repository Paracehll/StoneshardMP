using System;
using System.Collections.Generic;
using StoneForge;
using StoneshardMP.Features.Players;
using StoneshardMP.Net;

namespace StoneshardMP;

// The mod's settings (on its page in the Mods window): who we are, and the host's port and player limit.
// Where to join is asked by the Join Game dialog, which keeps the last address typed (JoinAddress: not on the page).
public sealed class MpSettings
{
    public TextSetting Name { get; }
    public TextSetting JoinAddress { get; }
    public NumberSetting Port { get; }
    public SliderSetting MaxPlayers { get; }
    public ToggleSetting ShowNames { get; }
    public ToggleSetting PartyFrames { get; }
    // (The party frames slid away - their tab; not on the settings page.)
    public ToggleSetting PartyHidden { get; }

    // Nameplate settings
    public ToggleSetting NameplateEnabled { get; }
    public SliderSetting NameplateSize { get; }
    public NumberSetting NameplateColor { get; }
    public SliderSetting NameplateAlpha { get; }

    // Logging settings
    public ToggleSetting ShowOtherPlayersLogs { get; }

    // Every setting indexed by the key it was registered with under ModSettings, so the menu controls can
    // read and write values generically by key instead of hardcoding each key in a switch statement.
    private readonly Dictionary<string, object> _byKey = new();

    public MpSettings(ModSettings settings)
    {
        Name = settings.Text("name", "Name", "", maxLength: 32, tooltip: "Your name to the other players (empty: your Steam name).");
        JoinAddress = settings.Text("joinAddress", "Join address", "127.0.0.1", maxLength: 64, tooltip: "The host's IP address or name, to join their game.");
        JoinAddress.Visible = false;
        // (Typed - digits only - and a port: 1 to 65535, what a UDP port can be.)
        Port = settings.Number("port", "Port", 7777, min: 1, max: ushort.MaxValue, tooltip: "The UDP port the host listens on (the host forwards it on their router to be reached over the internet).");
        MaxPlayers = settings.Slider("maxPlayers", "Max players", 4, min: 2, max: Net.Session.MaxPlayers, step: 1, tooltip: "Hosting: how many players, you included, can be in your game.");
        MaxPlayers.Format = value => $"{value:0}";
        ShowNames = settings.Toggle("showNames", "Name tags", true, "Other players' names over their characters.");
        PartyFrames = settings.Toggle("partyFrames", "Party frames", true, "A frame for each other player at the right of the screen: health, energy, level, status effects and which way they are.");
        PartyHidden = settings.Toggle("partyHidden", "Party frames hidden", false);
        PartyHidden.Visible = false;

        // Nameplate settings group
        NameplateEnabled = settings.Toggle("nameplateEnabled", "Show nameplates", true, "Whether to show nameplates over other players' characters.");
        NameplateSize = settings.Slider("nameplateSize", "Nameplate size", 1.0, min: 0.5, max: 2.0, step: 0.1, tooltip: "Size of the nameplate text.");
        NameplateSize.Format = value => $"{value:0.0}x";
        NameplateColor = settings.Number("nameplateColor", "Nameplate color (hex)", 0xFFFF00, min: 0, max: 0xFFFFFF, tooltip: "Color of the nameplate text as hex (default: 0xFFFF00 aqua).");
        NameplateAlpha = settings.Slider("nameplateAlpha", "Nameplate opacity", 1.0, min: 0.0, max: 1.0, step: 0.1, tooltip: "Opacity of the nameplate text (0 = invisible, 1 = fully opaque).");
        NameplateAlpha.Format = value => $"{value:0%}";

        // Logging settings
        ShowOtherPlayersLogs = settings.Toggle("showOtherPlayersLogs", "Show other players' logs", true, "Whether to show action log messages from other players in your log.");

        // Index each setting by the key it was created with, so controls can look it up generically.
        _byKey["name"] = Name;
        _byKey["joinAddress"] = JoinAddress;
        _byKey["port"] = Port;
        _byKey["maxPlayers"] = MaxPlayers;
        _byKey["showNames"] = ShowNames;
        _byKey["partyFrames"] = PartyFrames;
        _byKey["partyHidden"] = PartyHidden;
        _byKey["nameplateEnabled"] = NameplateEnabled;
        _byKey["nameplateSize"] = NameplateSize;
        _byKey["nameplateColor"] = NameplateColor;
        _byKey["nameplateAlpha"] = NameplateAlpha;
        _byKey["showOtherPlayersLogs"] = ShowOtherPlayersLogs;
    }

    /// <summary>Looks up a setting by the key it was registered with under ModSettings.</summary>
    public T? Get<T>(string key) where T : class
    {
        _byKey.TryGetValue(key, out var value);
        return value as T;
    }

    /// <summary>Gets the localized text for a mod menu key (e.g., "Follow", "Stop following", "Swap Position").</summary>
    /// <returns>Localized text for the current game language, or English fallback, or the key itself.</returns>
    public static string GetMenuText(string key) => Translation.Get(key);
}