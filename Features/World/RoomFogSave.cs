using StoneForge;

namespace StoneshardMP.Features.World;

// The fog of the room we're in lives in o_fogrender's grid until the room ends: its user event 1 (the game's fogSave)
// writes it into locationsFogDataMap, and nothing ever calls that. A save would keep the fog as the room was entered -
// and a client rejoining would lose what it explored since, because the fog it loads is its character's, sent back to
// the host. So every save first writes the fog into the map, as the room's end would.
public sealed class RoomFogSave
{
    public RoomFogSave(ModContext context)
    {
        SaveData.OnSaving(context, _ => Save());
    }

    private static void Save()
    {
        if (!Gm.InGame)
            return;
        foreach (Instance fogrender in Instances.All(GameObjectId.o_fogrender))
            if (!fogrender.IsNone && fogrender.Exists)
                Game.CallBuiltinAs("event_user", fogrender, fogrender, 1);
    }
}
