using StoneshardMP.Memory;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.Combat;

/// <summary>
/// A floating health-change text that appeared in one game - damage or healing, shown in the others at the same target
/// in the game's own style (scr_damage_info: text, color, crit, position). Only the text: no damage, no game logic.
/// </summary>
public readonly record struct HealthChangePacket(
    string Place,
    byte Kind,
    long UnitId,
    byte PlayerSlot,
    string BreakableKey,
    string Text,
    bool Crit,
    int Color) : IPacket
{
    public const byte PacketId = 93;

    public const byte Unit = 0;
    public const byte Player = 1;
    public const byte Breakable = 2;

    public byte Id => PacketId;

    public void Write(ref SpanReadWrite writer)
    {
        writer.Write(Place);
        writer.Write(Kind);
        writer.Write(UnitId);
        writer.Write(PlayerSlot);
        writer.Write(BreakableKey);
        writer.Write(Text);
        writer.Write(Crit);
        writer.Write(Color);
    }

    public static HealthChangePacket Read(ref SpanReadWrite reader) => new(
        Place: reader.ReadString(),
        Kind: reader.ReadByte(),
        UnitId: reader.Read<long>(),
        PlayerSlot: reader.ReadByte(),
        BreakableKey: reader.ReadString(),
        Text: reader.ReadString(),
        Crit: reader.ReadBoolean(),
        Color: reader.Read<int>());
}
