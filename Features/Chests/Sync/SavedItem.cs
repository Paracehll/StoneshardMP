using System.Text.Json;
using System.Text.Json.Nodes;

namespace StoneshardMP.Features.Chests;

// scr_save_item_single: [name, data, container, index, look, charge, stack, ...].
// DsList produces doubles, the network produces JsonElements and our own edits produce ints.
internal static class SavedItem
{
    public const int CellsPerContainer = 1024;

    public static string Name(JsonArray item)
        => item.Count > 0 && item[0]?.GetValueKind() == JsonValueKind.String ? item[0]!.GetValue<string>() : "";

    public static double Stack(JsonArray item) => Number(item, 6, 1);
    public static bool SameKind(JsonArray a, JsonArray b) => Name(a) == Name(b) && Number(a, 5, 0) == Number(b, 5, 0);
    public static bool Same(JsonArray a, JsonArray b) => SameKind(a, b) && Stack(a) == Stack(b);

    public static int? Cell(JsonArray item)
    {
        double container = Number(item, 2, -1), index = Number(item, 3, -1);
        return container is >= 0 and <= int.MaxValue / CellsPerContainer && index is >= 0 and < CellsPerContainer
            ? (int)container * CellsPerContainer + (int)index : null;
    }

    private static double Number(JsonArray item, int at, double otherwise)
    {
        if (item.Count <= at || item[at] is not JsonValue value)
            return otherwise;
        if (value.TryGetValue<double>(out double number))
            return number;
        if (value.TryGetValue<int>(out int integer))
            return integer;
        return value.TryGetValue<long>(out long whole) ? whole : otherwise;
    }
}
