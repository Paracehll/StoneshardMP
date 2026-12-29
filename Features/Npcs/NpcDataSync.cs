using System;
using StoneForge;
using StoneshardMP.Net;
using StoneshardMP.Net.Packets;

// An NPC's word of the world data (scr_npc_set_global_info): hooked to share it.
[assembly: HookScript(nameof(Scripts.scr_npc_set_global_info))]
[assembly: HookScript(nameof(Scripts.scr_npc_delete_global_info))]

namespace StoneshardMP.Features.Npcs;

// The words an NPC keeps in its settlement's world data (npc_data, its entry by id_name): the hostage's substate -
// "following" once their rescuer said "follow me", "waiting" once told to stay or let go - and the rest of their kind.
// A dialogue says them in one player's game alone (the others listen), so the hostage followed one screen and stood
// on the others, wherever its rescuer went. What one game writes goes to all of them now: each writes its own world
// data the same way (the game's own setter, as the NPC) and tells the NPC it has - its substate is what the walking
// reads, and a world data word alone would wait for the next setup to be read again.
// (Only the state's word goes as it is: the stock's is MerchantSync's to say, with its own keeping.)
public sealed class NpcDataSync
{
    // (The words shared here. The stock's lists are the trade sync's to keep.)
    private static readonly string[] Keys = { "hostage_substate" };

    private readonly ModContext _context;
    private readonly Session _session;
    private readonly Func<bool> _inSharedWorld;

    public NpcDataSync(ModContext context, Session session, Func<bool> inSharedWorld)
    {
        _context = context;
        _session = session;
        _inSharedWorld = inSharedWorld;
        session.On<NpcDataPacket>(Receive);
        // (After: the game's own write done, the word as it stands goes out.)
        Scripts.scr_npc_set_global_info.After(context, call =>
        {
            if (Arg(call, 0).AsString is { } key && Shares(key))
                Send(call, key, Arg(call, 1).Kind == GmKind.String ? Arg(call, 1).AsString : null);
        });
        Scripts.scr_npc_delete_global_info.After(context, call =>
        {
            if (Arg(call, 0).AsString is { } key && Shares(key))
                Send(call, key, null);
        });
    }

    public void Clear() { }

    private static bool Shares(string key)
        => Array.IndexOf(Keys, key) >= 0;

    private static GmValue Arg(ScriptCall call, int index)
        => index < call.Args.Length ? call.Args[index] : GmValue.Undefined;

    // The word's way out: which NPC (its id_name, and the settlement it keeps its data in), and what it now says.
    private void Send(ScriptCall call, string key, string? value)
    {
        if (!_session.Connected || !_inSharedWorld() || call.Self.IsNone || !call.Self.Exists)
            return;
        if (call.Self.Get("id_name") is not { Kind: GmKind.String } idName || idName.AsString == "")
            return;
        using GmArray? xy = call.Self.Get("village_xy").AsArray;
        if (xy == null || xy.Length < 2)
            return;
        _session.Send(new NpcDataPacket((short)xy[0].AsInt, (short)xy[1].AsInt, idName.AsString, key, value));
        _context.Log($"NPC {idName.AsString}: {key} = {value ?? "(taken back)"} goes to the others");
    }

    private void Receive(RemotePlayer from, NpcDataPacket packet)
    {
        if (!_inSharedWorld() || !Gm.InGame)
            return;
        foreach (Instance npc in Instances.All(GameObjectId.o_NPC, includeCulled: true))
        {
            if (npc.IsNone || !npc.Exists)
                continue;
            if (npc.Get("id_name") is not { Kind: GmKind.String } idName || idName.AsString != packet.Npc)
                continue;
            using GmArray? xy = npc.Get("village_xy").AsArray;
            if (xy == null || xy.Length < 2 || xy[0].AsInt != packet.TileX || xy[1].AsInt != packet.TileY)
                continue;
            // (The game's own setter, as the NPC: its world data word, kept with the save. And the word the walking
            // reads, told at once - a world data word alone waits for the next setup.)
            if (packet.Value is { } value)
            {
                Game.CallScript("scr_npc_set_global_info", npc, packet.Key, value);
                if (!npc.Get("substate").IsUndefined)
                    npc["substate"] = value;
            }
            else
            {
                Game.CallScript("scr_npc_delete_global_info", npc, packet.Key);
                if (!npc.Get("substate").IsUndefined)
                    npc["substate"] = "waiting";
            }
            _context.Log($"NPC {packet.Npc}: {packet.Key} = {packet.Value ?? "(taken back)"} as {from.Name} said");
        }
    }
}
