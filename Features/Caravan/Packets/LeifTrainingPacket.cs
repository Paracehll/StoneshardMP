using StoneshardMP.Memory;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.Caravan;

/// <summary>To everyone but the payer: Leif's Personal Training was paid for here, so every game there trains its
/// player too - the training each takes is that player's own setting's (LeifTraining). Gift: whether Leif's gift
/// was up when the payer paid, its one and a half on the training's experience and its length, for everyone.</summary>
public readonly record struct LeifTrainingPacket(bool Gift) : IPacket
{
    public const byte PacketId = 113;

    public byte Id => PacketId;

    public void Write(ref SpanReadWrite writer)
    {
        writer.Write(Gift);
    }

    public static LeifTrainingPacket Read(ref SpanReadWrite reader) => new(Gift: reader.ReadBoolean());
}