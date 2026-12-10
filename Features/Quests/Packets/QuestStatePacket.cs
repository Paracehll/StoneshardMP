using StoneshardMP.Memory;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.Quests;

/// <summary>Host to a client: the world's story so far - its quests (questsDataMap) and the quest book's list
/// (journalDataMap), each compressed JSON (JoinCompression), of the world whose seed it carries. A client that made
/// its own new character has none of it: the quests the world had before it joined were started with no shared call
/// to tell it, and its quest triggers and dialogue conditions read its own empty state - the winery's stolen wine's
/// camp trigger destroys itself there, and no confrontation can be had (#the stolen-wine story fight). Empty blobs:
/// the client asking for it.</summary>
public readonly record struct QuestStatePacket(double Seed, byte[] Quests, byte[] Journal) : IPacket
{
    public const byte PacketId = 93;

    public byte Id => PacketId;

    public void Write(ref SpanReadWrite writer)
    {
        writer.Write(Seed);
        writer.Write(Quests.Length);
        writer.Write((System.ReadOnlySpan<byte>)Quests);
        writer.Write(Journal.Length);
        writer.Write((System.ReadOnlySpan<byte>)Journal);
    }

    public static QuestStatePacket Read(ref SpanReadWrite reader) => new(
        Seed: reader.ReadDouble(),
        Quests: JoinCompression.ReadBlob(ref reader),
        Journal: JoinCompression.ReadBlob(ref reader));
}
