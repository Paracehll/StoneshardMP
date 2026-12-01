using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using StoneForge;

namespace StoneshardMP.Features.Players;

// Translation helper: loads a key + one column per language code from the CSV, its header naming them
// (key,en,zh-cn today; more columns are picked up as they are added).
// Game's own "Swap" text comes from global.context_menu[65].
// Fallback chain: current language -> English -> key.
public static class Translation
{
    private const int SwapIndex = 65;      // "Swap" in global.context_menu
    private const string CsvPath = "Features/Players/Translations.csv";

    // Game's global.language (1-12) -> CSV language code. The CSV header says which columns it has.
    private static readonly Dictionary<int, string> LanguageCodes = new()
    {
        [1] = "ru",
        [2] = "en",
        [3] = "zh-cn",
        [4] = "de",
        [5] = "es",
        [6] = "fr",
        [7] = "it",
        [8] = "pt",
        [9] = "pl",
        [10] = "tr",
        [11] = "ko",
        [12] = "ja",
    };

    private static readonly Dictionary<string, int> Columns = new(StringComparer.OrdinalIgnoreCase);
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

            bool headerRead = false;
            foreach (string line in File.ReadAllLines(fullPath))
            {
                if (string.IsNullOrWhiteSpace(line) || line.StartsWith("#"))
                    continue;
                string[] parts = line.Split(',');
                if (parts.Length < 2)
                    continue;

                // The first row may name the columns (key,en,zh-cn): remember where each language is.
                if (!headerRead)
                {
                    headerRead = true;
                    if (parts[0].Trim().Equals("key", StringComparison.OrdinalIgnoreCase))
                    {
                        for (int i = 1; i < parts.Length; i++)
                        {
                            string code = parts[i].Trim();
                            if (code.Length > 0)
                                Columns[code] = i - 1;
                        }
                        continue;
                    }
                }

                string key = parts[0].Trim();
                var values = parts.Skip(1).Select(p => p.Trim()).ToArray();
                if (key.Length > 0 && values.Length > 0)
                    Table[key] = values;
            }
        }
        catch (Exception)
        {
            // Log via context if available; table stays empty, fallbacks apply.
        }
    }

    /// <summary>Get the localized text for a menu key.
    /// - "Swap": reads from global.context_menu[65] (game's own localization).
    /// - Others: looks up in CSV table by current game language, falls back to English, then key.</summary>
    public static string Get(string key)
    {
        if (key == "Swap")
        {
            if (Game.Global["context_menu"].AsDsList is { Count: > SwapIndex } texts)
                return texts[SwapIndex].AsString;
            return key;
        }

        EnsureLoaded();
        if (!Table.TryGetValue(key, out var values))
            return key;

        int langId = Game.Global["language"].AsInt;
        if (LanguageCodes.TryGetValue(langId, out string? code)
            && Columns.TryGetValue(code, out int col)
            && col >= 0 && col < values.Length && values[col].Length > 0)
            return values[col];

        // English, or the first column (the file may predate the header convention), then the key itself.
        if (Columns.TryGetValue("en", out int enCol)
            && enCol >= 0 && enCol < values.Length && values[enCol].Length > 0)
            return values[enCol];
        if (values.Length > 0 && values[0].Length > 0)
            return values[0];
        return key;
    }

    /// <summary>Get the current effective language code with fallback to English.</summary>
    public static string GetCurrentLanguageCode()
        => LanguageCodes.TryGetValue(Game.Global["language"].AsInt, out string? code) ? code : "en";

    /// <summary>Get the language codes the CSV actually has a column for.</summary>
    public static string[] GetSupportedLanguages()
    {
        EnsureLoaded();
        return Columns.Keys.Select(c => c.ToLowerInvariant()).Distinct().ToArray();
    }
}
