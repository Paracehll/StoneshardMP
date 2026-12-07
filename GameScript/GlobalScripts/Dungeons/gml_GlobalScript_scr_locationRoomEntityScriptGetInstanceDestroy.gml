function scr_locationRoomEntityScriptGetInstanceDestroy(arg0)
{
    switch (arg0)
    {
        case "mobsMap":
            return scr_locationRoomEntityMobsInstanceDestroy;
        
        case "npcMap":
            return scr_locationRoomEntityNpcInstanceDestroy;
        
        case "corpsesMap":
            return scr_locationRoomEntityCorpsesInstanceDestroy;
        
        case "lootMap":
            return scr_locationRoomEntityLootInstanceDestroy;
        
        case "doorsMap":
            return scr_locationRoomEntityDoorsInstanceDestroy;
        
        case "transitionsMap":
            return scr_locationRoomEntityTransitionsInstanceDestroy;
        
        case "stuffMap":
            return scr_locationRoomEntityStuffInstanceDestroy;
        
        case "containersMap":
            return scr_locationRoomEntityContainersInstanceDestroy;
        
        case "marksMap":
            return scr_locationRoomEntityMarksInstanceDestroy;
        
        case "triggersMap":
            return scr_locationRoomEntityTriggersInstanceDestroy;
        
        case "sightsMap":
            return scr_locationRoomEntitySightsInstanceDestroy;
        
        case "insectsMap":
            return scr_locationRoomEntityInsectsInstanceDestroy;
    }
}
