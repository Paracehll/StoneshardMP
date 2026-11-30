using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using StoneForge;

namespace StoneshardMP.Features.Players;

// Translation helper: loads key,en,ru,zh-cn,zh-tw,de,es,fr,it,pt,pl,tr,ja,ko from CSV.
// Game's own "Swap" text comes from global.context_menu[65].
// Fallback chain: current language -> English -> key.
public static class Translation
{
    private const int SwapIndex = 65;      // "Swap" in global.context_menu
    private const string CsvPath = "Features/Players/Translations.csv";

    // Language ID -> (name, CSV column index). Game uses numeric IDs 1-12.
    private static readonly Dictionary<int, (string Name, int Col)> LangMap = new()
    {
        [1] = ("Russian", 2),
        [2] = ("English", 3),
        [3] = ("Chinese", 4),
        [4] = ("German", 5),
        [5] = ("Spanish", 6),
        [6] = ("French", 7),
        [7] = ("Italian", 8),
        [8] = ("Portuguese", 9),
        [9] = ("Polish", 10),
        [10] = ("Turkish", 11),
        [11] = ("Korean", 12),
        [12] = ("Japanese", 13),
    };

    private static readonly Dictionary<string, string[]> Table = new();
    private static bool _loaded;
    private static ModContext? _context;

    /// <summary>Set the mod context (called once from MultiplayerMod.Load).</summary>
    public static void Initialize(ModContext context)
    {
        _context = context;
    }

    /// <summary>Load the CSV once. Safe to call multiple times.</summary>
    private static void EnsureLoaded()
    {
        if (_loaded || _context == null)
            return;
        _loaded = true;

        try
        {
            string modFolder = _context.Files.ModFolder;
            if (string.IsNullOrEmpty(modFolder))
                return;

            string fullPath = Path.Combine(modFolder, CsvPath);
            if (!File.Exists(fullPath))
                return;

            foreach (string line in File.ReadAllLines(fullPath))
            {
                if (string.IsNullOrWhiteSpace(line) || line.StartsWith("#"))
                    continue;
                string[] parts = line.Split(',');
                if (parts.Length >= 3)
                {
                    string key = parts[0].Trim();
                    var values = parts.Skip(1).Select(p => p.Trim()).ToArray();
                    if (key.Length > 0 && values.Length > 0)
                        Table[key] = values;
                }
            }
        }
        catch (Exception ex)
        {
            // Log via context if available; table stays empty, fallbacks apply.
        }
    }

    /// <summary>Get the localized text for a menu key.
    /// - "Swap": reads from global.context_menu[65] (game's own localization).
    /// - Others: looks up in CSV table by current game language ID, falls back to English, then key.</summary>
    public static string Get(string key)
    {
        if (key == "Swap")
        {
            if (Game.Global["context_menu"].AsDsList is { Count: > 65 } texts)
                return texts[65].AsString;
            return key;
        }

        EnsureLoaded();
        if (Table.TryGetValue(key, out var values))
        {
            int langId = Game.Global["language"].AsInt;
            if (LangMap.TryGetValue(langId, out var lang))
            {
                int col = lang.Col - 1; // CSV columns are 0-based in array
                if (col >= 0 && col < values.Length && values[col].Length > 0)
                    return values[col];
            }
            // Fallback to English (column 3 = index 1)
            if (values.Length > 1 && values[1].Length > 0)
                return values[1];
            if (values.Length > 0 && values[0].Length > 0)
                return values[0];
        }
        return key;
    }

    /// <summary>Get the current effective language code with fallback to English.</summary>
    public static string GetCurrentLanguageCode()
    {
        int langId = Game.Global["language"].AsInt;
        if (LangMap.TryGetValue(langId, out var lang))
            return lang.Name.ToLowerInvariant();
        return "en";
    }

    /// <summary>Get all supported language codes for UI (derived from LangMap).</summary>
    public static string[] GetSupportedLanguages()
        => LangMap.Values.Select(l => l.Name.ToLowerInvariant()).Distinct().ToArray();
}