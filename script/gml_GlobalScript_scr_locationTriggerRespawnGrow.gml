function scr_locationTriggerRespawnGrow(arg0, arg1)
{
    var _tileType = scr_globaltile_get("Type", arg0, arg1);
    var _tileSubtype = scr_globaltile_get("Subtype", arg0, arg1);
    var _locationTag = scr_locationGenerateTag(arg0, arg1);
    
    switch (_tileType)
    {
        case "Settlement":
            scr_locationFlagSet(_locationTag, 32);
            scr_locationFlagSet(_locationTag, 128);
            scr_locationFlagSet(_locationTag, 512);
            scr_locationFlagSet(_locationTag, 65536);
            scr_globaltile_set("growSeed", -2, arg0, arg1);
            scr_globaltile_generation_delete("growSpawnModifier", arg0, arg1);
            break;
        
        case "Dungeon":
            scr_locationFlagSet(_locationTag, 32);
            scr_locationFlagSet(_locationTag, 128);
            scr_locationFlagSet(_locationTag, 512);
            scr_locationFlagSet(_locationTag, 65536);
            scr_globaltile_set("growSeed", -2, arg0, arg1);
            scr_globaltile_generation_delete("growSpawnModifier", arg0, arg1);
            break;
        
        case "RandomEncounter":
            scr_locationFlagSet(_locationTag, 32);
            scr_locationFlagSet(_locationTag, 128);
            scr_locationFlagSet(_locationTag, 512);
            scr_locationFlagSet(_locationTag, 65536);
            scr_globaltile_set("growSeed", -2, arg0, arg1);
            scr_globaltile_generation_delete("growSpawnModifier", arg0, arg1);
            break;
        
        case "PointOfInterest":
            var _presetTag = scr_globaltile_get("Preset", arg0, arg1, "N/A");
            scr_locationFlagSet(_locationTag, 32);
            scr_locationFlagSet(_locationTag, 128);
            scr_locationFlagSet(_locationTag, 512);
            scr_locationFlagSet(_locationTag, 65536);
            scr_locationPresetFlagUnset(_locationTag, _presetTag, 32);
            scr_globaltile_set("growSeed", -2, arg0, arg1);
            scr_globaltile_generation_delete("growSpawnModifier", arg0, arg1);
            break;
        
        case "Wild":
            if (arg0 != scr_caravanPositionGetX() && arg1 != scr_caravanPositionGetY())
            {
                scr_locationFlagSet(_locationTag, 32);
                scr_locationFlagSet(_locationTag, 128);
                scr_locationFlagSet(_locationTag, 512);
                scr_locationFlagSet(_locationTag, 65536);
                scr_globaltile_set("growSeed", -2, arg0, arg1);
                scr_globaltile_generation_delete("growSpawnModifier", arg0, arg1);
            }
            
            break;
    }
}
