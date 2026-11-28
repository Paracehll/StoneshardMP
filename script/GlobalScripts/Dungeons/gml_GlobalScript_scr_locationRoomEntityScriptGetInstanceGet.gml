function scr_locationRoomEntityScriptGetInstanceGet(arg0)
{
    switch (arg0)
    {
        case "mobsMap":
            return scr_locationRoomEntityMobsInstanceGet;
        
        case "npcMap":
            return scr_locationRoomEntityNpcInstanceGet;
        
        case "corpsesMap":
            return scr_locationRoomEntityCorpsesInstanceGet;
        
        case "lootMap":
            return scr_locationRoomEntityLootInstanceGet;
        
        case "doorsMap":
            return scr_locationRoomEntityDoorsInstanceGet;
        
        case "transitionsMap":
            return scr_locationRoomEntityTransitionsInstanceGet;
        
        case "stuffMap":
            return scr_locationRoomEntityStuffInstanceGet;
        
        case "containersMap":
            return scr_locationRoomEntityContainersInstanceGet;
        
        case "marksMap":
            return scr_locationRoomEntityMarksInstanceGet;
        
        case "triggersMap":
            return scr_locationRoomEntityTriggersInstanceGet;
        
        case "sightsMap":
            return scr_locationRoomEntitySightsInstanceGet;
        
        case "insectsMap":
            return scr_locationRoomEntityInsectsInstanceGet;
    }
}
