
namespace StoneshardMP.Features.Ores;

/// <summary>What an OrePacket says about an ore vein.</summary>
public enum OreKind : byte
{
    // It was mined at the sender: Amount is the HP it lost (the pickaxe's damage - its stage breaks in every
    // game alike, as the game's own animation end runs it there).
    Damage = 0,
    // The place owner's roster (Data: JSON OreState[]): every vein it has, as it stands - matched by position,
    // since a vein's kind is rolled by its spawner in each game (below).
    Roster = 1,
}
