using System;
using StoneForge;

namespace StoneshardMP.Features.Menu;

// The mod's version line on the main menu - "StoneshardMP 0.6.1 build 1234", mod.json's name and version and the
// build number deploy.bat stamped (build.txt, the commit the deployed copy was made from) - at the screen's
// bottom-right corner, mirroring the line StoneForge injects at the bottom-left (its "StoneForge <version>"):
// the same corner margin and height, in the game's muted text colour (#95796A, Draw.Muted). The word for the
// build number is the mod's own (menu.versionStamp: "{0} build {1}", the name and version as one are not words);
// read once, as the mod loads. A label of ours on the main menu's screen (shown only while the menu is up),
// right-aligned into the corner in the game's own text (Draw.Text, half size with its shadow).
public sealed class VersionStamp
{
    // Where our line sits, from the screen's bottom-right corner, in UI units (the game's UI scale) - the margin
    // and height the loader's corner line keeps. Nudge RightY if it ever sits wrongly against the loader's.
    private const double RightX = 8, RightY = 4;

    // private const string TextKey = "menu.versionStamp";

    // The build number deploy.bat writes into the deployed mod: one line, the commit's number in the repository.
    private const string BuildFile = "build.txt";

    private readonly ModLocalization _texts;

    public VersionStamp(ModContext context, ModLocalization texts)
    {
        _texts = texts;
        var manifest = context.Manifest;
        string nameVersion = $"{manifest.Name} {manifest.Version}"; 
        // (A label never takes the mouse, and the screen drops it with the mod - nothing to hold or undo here.
        // Right-aligned with no width: the label sits at the corner and its text runs left from the margin.)
        context.UI.MainMenu.Add(new UILabel(
            $"{nameVersion} build {BuildNumber(context)}",
            RightX, RightY, Draw.Muted)
        {
            Anchor = UIAnchor.BottomRight,
            Align = Draw.AlignRight,
        });
    }

    // The build number to show, from build.txt in the mod's own folder - null without one (a release's zip has
    // none: its version is the whole story) or with one that says nothing.
    private static string? BuildNumber(ModContext context)
    {
        try
        {
            if (!context.Files.Exists(BuildFile))
                return null;
            string? text = context.Files.ReadAllText(BuildFile);
            string line = text is { Length: > 0 } ? text.Split('\n')[0].Trim() : "";
            return line.Length > 0 && line.Length <= 16 && ulong.TryParse(line, out _) ? line : null;
        }
        catch (Exception)
        {
            return null;    // (A stamp is nothing to break the mod's load over.)
        }
    }
}
