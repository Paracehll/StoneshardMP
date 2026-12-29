using System;

namespace StoneshardMP.Features.Ores;

// One ore vein as the place's owner has it (OreSync): its object by name (no asset IDs cross the wire), where it
// stands (a vein is made at its spawner's place + half a tile, the same in every game), the HP left of its
// current stage (at or under 0: the stage is breaking), its stage's sprite, and whether it's mined out
// (is_execute: its last stage gone, no more to take). Matched by position (Key): which vein - copper, iron... -
// and whether there is one at all is its spawner's roll, made afresh in each game.
// RoomType/RoomTag/RoomPreset: the vein's room-entity stamp, as its spawner made it ("static"/"room"/"default"
// in a dungeon) - the stamp the place's save keeps it by (below), so a vein made to match the owner's in
// another game is saved and loaded as the spawner's own vein is.
public readonly record struct OreState(string Object, double X, double Y, double Hp, double Sprite, bool Execute,
    string RoomType, string RoomTag, string RoomPreset)
{
    public string Key => $"{Math.Floor(X)}_{Math.Floor(Y)}";

    public bool Valid => !string.IsNullOrEmpty(Object) && Object.Length <= 64
        && !string.IsNullOrEmpty(RoomType) && RoomType.Length <= 64
        && !string.IsNullOrEmpty(RoomTag) && RoomTag.Length <= 64
        && !string.IsNullOrEmpty(RoomPreset) && RoomPreset.Length <= 64
        && double.IsFinite(X) && double.IsFinite(Y) && double.IsFinite(Hp) && double.IsFinite(Sprite);
}
