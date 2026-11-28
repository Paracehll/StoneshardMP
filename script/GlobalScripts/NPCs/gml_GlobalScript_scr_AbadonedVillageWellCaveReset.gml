function scr_AbadonedVillageWellCaveReset()
{
    if (!ds_map_exists(global.characterDataMap, "AbadonedVillageWellCaveReset"))
    {
        var _locationName = ds_map_find_value_ext(global.characterDataMap, "checkpointLocation", "N/A");
        var _locationIndex = __asset_get_index(_locationName);
        
        if (_locationIndex == 962)
        {
            global.position_tag = "AbadonedVillageWell";
            ds_map_replace(global.characterDataMap, "checkpointLocation", room_get_name(r_AbadonedVillage));
        }
        
        var _locationData = scr_glmap_getLocation("PlagueVillage");
        
        if (!__is_undefined(_locationData))
            scr_locationRoomDelete(scr_locationGenerateTag(_locationData.x, _locationData.y), scr_locationRoomGenerateTagRoom(962));
        
        ds_map_set(global.characterDataMap, "AbadonedVillageWellCaveReset", true);
    }
}
