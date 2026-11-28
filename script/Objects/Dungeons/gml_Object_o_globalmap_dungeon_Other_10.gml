event_inherited();
var _currentFloorNumber = scr_glmap_getDungeonFloorNumber(tier);
var _levelsList = __dsDebuggerListCreate();
scr_globaltile_dungeon_set("has_contract", false, gridX, gridY);
scr_globaltile_dungeon_set("contract_map", -4, gridX, gridY);
scr_globaltile_dungeon_set("contract_script", -4, gridX, gridY);
scr_globaltile_dungeon_set("id", "Dungeon" + string(gridX) + "/" + string(gridY), gridX, gridY);
scr_globaltile_dungeon_set("dungeon_type", "Crypt", gridX, gridY);
scr_globaltile_dungeon_set("dungeon_faction", object_get_name(o_vamp), gridX, gridY);
scr_globaltile_dungeon_set("dungeon_tier", tier, gridX, gridY);
scr_globaltile_dungeon_set("mob_lvl_min", mobTier.Min, gridX, gridY);
scr_globaltile_dungeon_set("mob_lvl_max", mobTier.Max, gridX, gridY);
scr_globaltile_dungeon_set("SU", su, gridX, gridY);
scr_globaltile_dungeon_set("dungeon_danger", choose("Low", "Medium", "High"), gridX, gridY);
scr_globaltile_dungeon_set("dungeon_size", 1, gridX, gridY);
scr_globaltile_dungeon_set("dungeon_loot", 1, gridX, gridY);
scr_globaltile_dungeon_set("dungeon_reset", 0, gridX, gridY);
scr_globaltile_dungeon_set("dungeon_is_open", true, gridX, gridY);
scr_globaltile_dungeon_set("boss_alive", true, gridX, gridY);
scr_globaltile_dungeon_set("isComplete", false, gridX, gridY);
scr_globaltile_dungeon_set("Boss_Type", object_get_name(choose(o_occultist, o_necromancer)), gridX, gridY);
scr_globaltile_dungeon_set("NPC_Name", "", gridX, gridY);
scr_globaltile_dungeon_set("DungeonSeed", scr_dungeonGetClearSeed(_currentFloorNumber), gridX, gridY);
scr_globaltile_dungeon_set("dungeon_amountFloors", _currentFloorNumber, gridX, gridY);
scr_globaltile_dungeon_set("dungeon_secretFloor", -4, gridX, gridY);
scr_globaltile_dungeon_set("dungeon_questFloor", "N/A", gridX, gridY);
scr_globaltile_dungeon_set("dungeon_modificationFloor", -4, gridX, gridY);
scr_globaltile_dungeon_set_list("dungeon_levels", _levelsList, gridX, gridY);
scr_globaltile_dungeon_set_map("roomsDropCurrentMap", __dsDebuggerMapCreate(), gridX, gridY);
scr_globaltile_dungeon_set_map("roomsDropMap", __dsDebuggerMapCreate(), gridX, gridY);
scr_globaltile_dungeon_set_map("saveGraphMap", __dsDebuggerMapCreate(), gridX, gridY);
owner = scr_glmap_findOwner(scr_globaltile_get("Owner", gridX, gridY));

if (owner != -4)
{
    ownerX = owner.gridX;
    ownerY = owner.gridY;
    var _list = scr_globaltile_get("linked_dungeons", ownerX, ownerY);
    var _room_type = scr_globaltile_get("room_type", ownerX, ownerY);
    
    if (_list != -4)
    {
        ds_list_add(_list, string(gridX) + "_" + string(gridY));
        var _dist = max(abs(ownerX - gridX), abs(ownerY - gridY));
        scr_globaltile_dungeon_set("distance", _dist, gridX, gridY);
        scr_globaltile_dungeon_set("village_type", _room_type, gridX, gridY);
    }
}
else
{
    isSpecial = true;
    scr_globaltile_dungeon_set("IsSpecial", isSpecial, gridX, gridY);
}
