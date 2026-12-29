using System;
using System.Collections.Generic;
using System.Globalization;
using System.Linq;

namespace StoneshardMP.Net;

// Another player's skills, as the inspection card (the game's Explore window) shows them: the active skills on their
// fast panel - their names (the keys of the game's skill table: "Advance", "Seal_of_Power", ...) with the turns left
// on each one's cooldown (KD, as the skill icons read it) - and their open passive skills, by object name
// ("o_pass_skill_courage"). Sent apart from the state and the profile, like them: it changes when a skill is learned,
// swapped or cast. As text (SkillsPacket): "Advance:3,Taking_Aim:0|o_pass_skill_courage,o_pass_skill_dual_wielding_training".
public sealed record PlayerSkills((string Name, float Kd)[] Actives, string[] Passives)
{
    /// <summary>The actives as sent ("Name:kd,..."): what the stand-in's active set is reconciled against.</summary>
    public string ActivesText => string.Join(",", Actives.Select(active => active.Name + ":" + FormatKd(active.Kd)));

    /// <summary>The passives as sent ("o_pass_skill_courage,...").</summary>
    public string PassivesText => string.Join(",", Passives);

    public override string ToString() => ActivesText + "|" + PassivesText;

    private static string FormatKd(float kd)
        => Math.Max(0, (long)Math.Round(kd)).ToString(CultureInfo.InvariantCulture);

    public static PlayerSkills? Parse(string text)
    {
        // (None sent yet is "" - a player with no skills on their panel and no passive open.)
        if (text.Length == 0)
            return new PlayerSkills(Array.Empty<(string, float)>(), Array.Empty<string>());
        string[] fields = text.Split('|');
        if (fields.Length != 2)
            return null;
        var actives = new List<(string, float)>();
        if (fields[0].Length > 0)
        {
            foreach (string entry in fields[0].Split(','))
            {
                int at = entry.LastIndexOf(':');
                if (at <= 0
                    || !float.TryParse(entry.AsSpan(at + 1), NumberStyles.Float, CultureInfo.InvariantCulture, out float kd))
                    continue;
                actives.Add((entry[..at], Math.Max(0, kd)));
            }
        }
        string[] passives = fields[1].Length > 0
            ? fields[1].Split(',').Where(name => name.Length > 0).ToArray()
            : Array.Empty<string>();
        return new PlayerSkills(actives.ToArray(), passives);
    }
}
