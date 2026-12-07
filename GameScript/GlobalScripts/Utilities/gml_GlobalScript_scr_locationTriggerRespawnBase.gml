function scr_locationTriggerRespawnBase(arg0, arg1)
{
    var _tileType = scr_globaltile_get("Type", arg0, arg1);
    var _tileSubtype = scr_globaltile_get("Subtype", arg0, arg1);
    var _locationTag = scr_locationGenerateTag(arg0, arg1);
    
    switch (_tileType)
    {
        case "Settlement":
            scr_locationFlagSet(_locationTag, 1);
            scr_locationFlagSet(_locationTag, 2);
            scr_locationFlagSet(_locationTag, 4);
            scr_locationFlagSet(_locationTag, 16);
            scr_locationFlagSet(_locationTag, 2048);
            scr_locationFlagSet(_locationTag, 4096);
            scr_locationFlagSet(_locationTag, 8192);
            scr_locationFlagSet(_locationTag, 32768);
            scr_globaltile_set("mobsSeed", -2, arg0, arg1);
            break;
        
        case "Dungeon":
            var _floors = scr_globaltile_dungeon_get("dungeon_amountFloors", arg0, arg1);
            
            for (var _f = 1; _f <= _floors; _f++)
            {
                var _roomTag = scr_locationRoomGenerateTagDungeon(_f);
                var _fogTag = scr_fogGenerateTag(_locationTag, _roomTag);
                
                if (ds_map_exists(global.locationsFogDataMap, _fogTag))
                    ds_map_delete(global.locationsFogDataMap, _fogTag);
                
                scr_locationRoomDelete(_locationTag, _roomTag);
            }
            
            scr_locationFlagSet(_locationTag, 1);
            scr_locationFlagSet(_locationTag, 2);
            scr_locationFlagSet(_locationTag, 4);
            scr_locationFlagSet(_locationTag, 16);
            scr_locationFlagSet(_locationTag, 8192);
            scr_locationFlagSet(_locationTag, 32768);
            scr_globaltile_set("mobsSeed", -2, arg0, arg1);
            break;
        
        case "RandomEncounter":
            var _presetTag = scr_globaltile_get("Preset", arg0, arg1, "N/A");
            scr_locationFlagSet(_locationTag, 1);
            scr_locationFlagSet(_locationTag, 2);
            scr_locationFlagSet(_locationTag, 4);
            scr_locationFlagSet(_locationTag, 16);
            scr_locationFlagSet(_locationTag, 32768);
            scr_locationPresetFlagUnset(_locationTag, _presetTag, 1);
            scr_globaltile_set("mobsSeed", -2, arg0, arg1);
            break;
        
        case "PointOfInterest":
            if (_tileSubtype == "Location")
            {
                scr_locationFlagSet(_locationTag, 1);
                scr_locationFlagSet(_locationTag, 2);
                scr_locationFlagSet(_locationTag, 4);
                scr_locationFlagSet(_locationTag, 16);
                scr_locationFlagSet(_locationTag, 8192);
                scr_locationFlagSet(_locationTag, 32768);
            }
            else
            {
                var _presetTag = scr_globaltile_get("Preset", arg0, arg1, "N/A");
                scr_locationFlagSet(_locationTag, 1);
                scr_locationFlagSet(_locationTag, 2);
                scr_locationFlagSet(_locationTag, 4);
                scr_locationFlagSet(_locationTag, 16);
                scr_locationFlagSet(_locationTag, 4096);
                scr_locationFlagSet(_locationTag, 2048);
                scr_locationFlagSet(_locationTag, 8192);
                scr_locationFlagSet(_locationTag, 32768);
                scr_locationPresetFlagSet(_locationTag, _presetTag, 32);
                scr_locationPresetFlagSet(_locationTag, _presetTag, 256);
                scr_globaltile_set("containersSeed", seed_generate(), arg0, arg1);
            }
            
            scr_globaltile_set("mobsSeed", -2, arg0, arg1);
            scr_globaltile_set("presetSeed", -2, arg0, arg1);
            break;
        
        case "Wild":
            if (arg0 == scr_caravanPositionGetX() && arg1 == scr_caravanPositionGetY())
            {
                scr_locationFlagSet(_locationTag, 4);
            }
            else
            {
                scr_locationFlagSet(_locationTag, 1);
                scr_locationFlagSet(_locationTag, 2);
                scr_locationFlagSet(_locationTag, 4);
                scr_locationFlagSet(_locationTag, 16);
                scr_locationFlagSet(_locationTag, 4096);
                scr_locationFlagSet(_locationTag, 2048);
                scr_locationFlagSet(_locationTag, 8192);
                scr_locationFlagSet(_locationTag, 32768);
                scr_globaltile_set("mobsSeed", -2, arg0, arg1);
            }
            
            break;
    }
}
