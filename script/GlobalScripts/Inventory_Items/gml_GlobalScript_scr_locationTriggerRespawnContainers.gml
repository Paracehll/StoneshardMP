function scr_locationTriggerRespawnContainers(arg0, arg1)
{
    var _tileType = scr_globaltile_get("Type", arg0, arg1);
    var _tileSubtype = scr_globaltile_get("Subtype", arg0, arg1);
    var _locationTag = scr_locationGenerateTag(arg0, arg1);
    
    switch (_tileType)
    {
        case "Settlement":
            scr_locationFlagSet(_locationTag, 1024);
            scr_globaltile_set("containersSeed", seed_generate(), arg0, arg1);
            break;
        
        case "Dungeon":
            scr_locationFlagSet(_locationTag, 1024);
            scr_globaltile_set("containersSeed", seed_generate(), arg0, arg1);
            break;
        
        case "PointOfInterest":
            scr_locationFlagSet(_locationTag, 1024);
            scr_globaltile_set("containersSeed", seed_generate(), arg0, arg1);
            break;
        
        case "Wild":
            scr_locationFlagSet(_locationTag, 1024);
            scr_globaltile_set("containersSeed", seed_generate(), arg0, arg1);
            break;
    }
}
