using StoneForge;

namespace StoneshardMP.Features.Caravan;

// The camp's people - Verren and the followers - come back at a camp as they were saved there (the caravan's roomMap:
// where they stood, and their state). One saved out of sight - the game's "transition": gone through a door, flattened
// and put at x 10000 (scr_invis_enable_npc) - came back so each time: nothing at a camp has a door to bring them out of,
// so they were gone for good, in every player's game, reloads and all (#107, Verren). Such a record is dropped as the
// camp is set up, and the game puts them where they first stand in a camp instead; others are left alone.
public sealed class CampPeopleGuard
{
    private static readonly string[] Records = { "npcVerrenDataMap", "npcLeifDataMap", "npcDarrelDataMap", "npcAldaDataMap" };
    // (Where scr_invis_enable_npc puts them: further than any room goes.)
    private const double OutOfSight = 10000 - 26;

    public CampPeopleGuard(ModContext context)
        => context.OnCode("gml_Object_o_caravanLoader_Other_10", before: (_, _) =>
        {
            if (Game.Global["caravanRoomMap"].AsDsMap is not { Exists: true } camp)
                return false;
            foreach (string record in Records)
            {
                if (camp.GetMap(record) is not { } person)
                    continue;
                string state = person.GetMap("dataMap") is { } data && data["state"] is { Kind: GmKind.String } saved ? saved.AsString : "";
                double x = person["x"] is { Kind: GmKind.Real } at ? at.AsReal : 0;
                if (state != "transition" && x < OutOfSight)
                    continue;
                context.Log($"Caravan camp: {record} was saved out of sight (state \"{state}\", x {x:0}): placed anew");
                Game.CallScript("scr_caravanRoomEntitySaveDataDelete", default, record);
            }
            return false;
        });
}
