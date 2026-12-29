using System;
using System.Collections.Generic;
using System.Text.Json.Nodes;
using StoneshardMP.Features.Loot;
using StoneshardMP.Memory;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Net.Worker;

// A job for the item worker (ItemWorker), and what comes of it: the wire half of a loot packet the place's
// owner sends its followers (LootSync) - a snapshot of, or changes to, its ground loot. Pure data only, no
// StoneForge types: the game's thread captures the loot's state into a LootBuildJob (LootEntry per item, as
// strings and numbers), the worker thread builds the packet body from it - the JSON document, the gzip,
// LootPacket's layout over it - and the game's thread applies the LootBuildResult (folds it into its tables,
// sends it). Nothing here reads or writes the game, so either thread may run it.

// One ground-loot item for the wire, as the game's thread captured it: its sync id, its matching key, its
// saved state (JSON, "" for a static one), its throw's arc if it's in the air (ItemFlight.ToJson's text, null
// once landed), and the drop token of the follower it came from ("" if none). The worker turns these into the
// entry's JSON - {u, k, j, f, t}, in that order, as it has always been.
public readonly record struct LootEntry(long Uid, string Key, string Json, string? Flight, string Token);

// A loot packet to build: which kind, for which place, to which followers (the job's result is sent to each),
// the entries the document is made of, the sync ids gone from the world, and the generation of the owner's
// tables it was captured from (LootSync bumps that whenever they start over, and drops a result of an older
// generation where it comes back).
public readonly record struct LootBuildJob(
    LootKind Kind,
    string Place,
    int[] Followers,
    List<LootEntry> Entries,
    long[] Gone,
    long Generation)
{
    // Builds the packet body: the entries as their JSON document (a snapshot: the array of them; changes:
    // {add: [...], gone: [...]}), compressed as the wire has it (JoinCompression), and LootPacket's own layout
    // written over it (kind, place, data length, data) - all but the [id][from][to] header Session frames a
    // packet with, which goes on at the send (Session.SendPreEncoded). A build that goes wrong comes back
    // Failed with why, for the caller to log where it applies results: its tables were never touched by the
    // capture, so the next pass re-derives and nothing is lost.
    public LootBuildResult Build()
    {
        try
        {
            JsonNode doc = Kind == LootKind.Snapshot ? SnapshotDoc() : ChangesDoc();
            byte[] data = JoinCompression.Compress(doc.ToJsonString());
            var writer = new SpanReadWrite();
            writer.Write((byte)Kind);
            writer.Write(Place);
            writer.Write(data.Length);
            writer.Write((ReadOnlySpan<byte>)data);
            return new LootBuildResult(Kind, Place, Generation, Followers, writer.GetBufferToPosition().ToArray(),
                Gone, Entries.Count, false, null);
        }
        catch (Exception e)
        {
            // (One line for the game's log: what went wrong, where.)
            return new LootBuildResult(Kind, Place, Generation, Followers, null, Gone, Entries.Count, true,
                $"{e.GetType().Name}: {e.Message}");
        }
    }

    // The document's entries - each {u: sync id, k: matching key, j: its saved state, f: its throw if it's in
    // the air, t: the drop token a follower gave it ("" if none)} - as a JSON array, in the order captured.
    private JsonArray SnapshotDoc()
    {
        var add = new JsonArray();
        foreach (LootEntry entry in Entries)
            add.Add(new JsonObject
            {
                ["u"] = entry.Uid, ["k"] = entry.Key, ["j"] = entry.Json,
                ["f"] = entry.Flight is { } flight ? JsonNode.Parse(flight) : null,
                ["t"] = entry.Token,
            });
        return add;
    }

    private JsonObject ChangesDoc() => new() { ["add"] = SnapshotDoc(), ["gone"] = GoneDoc() };

    private JsonArray GoneDoc()
    {
        var gone = new JsonArray();
        foreach (long uid in Gone)
            gone.Add(uid);
        return gone;
    }
}

// What the worker built (or why it couldn't): the packet body ready to send to each of the job's followers
// (null when Failed), the sync ids gone from the world (the owner's tables drop them from their known), the
// count of entries built (for the owner's log line), and the job's kind, place, generation and followers it
// came of - LootSync checks the place and generation against its tables where the result lands, and drops a
// stale or failed one.
public readonly record struct LootBuildResult(
    LootKind Kind,
    string Place,
    long Generation,
    int[] Followers,
    byte[]? Body,
    long[] Gone,
    int Entries,
    bool Failed,
    string? Why);
