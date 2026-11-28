var _tileType = scr_globaltile_get("Type");
var _tileSubtype = scr_globaltile_get("Subtype");
var _tileClass = scr_globaltile_get("Class");

switch (_tileType)
{
    case "PointOfInterest":
        var _presetName = scr_globaltile_get("Preset", global.playerGridX, global.playerGridY, "N/A");
        
        if (_presetName != "N/A")
        {
            if (_tileSubtype == "Camp")
            {
                scr_camp_generation();
            }
            else
            {
                var _presetSizeArray = scr_preset_get_size(_presetName, global.presets_map_encounter);
                var _x = scr_round_cell((room_width - _presetSizeArray[0]) / 2);
                var _y = scr_round_cell((room_height - _presetSizeArray[1]) / 2);
                scr_locationRoomPresetBiomeCreate(_x, _y, _presetName);
            }
        }
        
        break;
    
    case "RandomEncounter":
        var _randomRoadList = __dsDebuggerListCreate();
        var _randomRoadOutRangeList = __dsDebuggerListCreate();
        ds_list_copy(_randomRoadList, randomRoadList);
        ds_list_copy(_randomRoadOutRangeList, randomRoadOutRangeList);
        
        switch (_tileClass)
        {
            case "RoadCart":
                var _cartRoadDataArray = scr_biome_cart_find_road(scr_globaltile_get("Preset", global.playerGridX, global.playerGridY, "N/A"), _randomRoadList, _randomRoadOutRangeList);
                var _cartPresetName = _cartRoadDataArray[0];
                var _cartRoadID = _cartRoadDataArray[1];
                var _cartRoadX = _cartRoadDataArray[2];
                var _cartRoadY = _cartRoadDataArray[3];
                
                if (_cartPresetName != "N/A")
                    scr_locationRoomPresetBiomeCreate(_cartRoadX, _cartRoadY, _cartPresetName);
                
                break;
            
            case "RoadAltar":
                var _presetName = scr_globaltile_get("Preset", global.playerGridX, global.playerGridY, "N/A");
                ds_list_shuffle(_randomRoadList);
                
                for (var i = 0; i < ds_list_size(_randomRoadList); i++)
                {
                    var _road = ds_list_find_value(_randomRoadList, i);
                    
                    if (_road.object_index == o_road01)
                    {
                        scr_locationRoomPresetBiomeCreate(scr_round_cell(_road.x), scr_round_cell(_road.y - 52), _presetName);
                        break;
                    }
                    
                    if (_road.object_index == o_road02)
                    {
                        if (scr_globaltile_get("Location") == "Altar05")
                            scr_locationRoomPresetBiomeCreate(scr_round_cell(_road.x + 52), scr_round_cell(_road.y), _presetName);
                        else
                            scr_locationRoomPresetBiomeCreate(scr_round_cell(_road.x + choose(52, -52)), scr_round_cell(_road.y), _presetName);
                        
                        break;
                    }
                }
                
                break;
        }
        
        _randomRoadList = __dsDebuggerListDestroy(_randomRoadList);
        _randomRoadOutRangeList = __dsDebuggerListDestroy(_randomRoadOutRangeList);
}
