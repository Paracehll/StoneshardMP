function scr_locationRoomEntityScriptGetInstanceCreate(arg0)
{
    switch (arg0)
    {
        case "mobsMap":
            return scr_locationRoomEntityMobsInstanceCreate;
        
        case "npcMap":
            return scr_locationRoomEntityNpcInstanceCreate;
        
        case "corpsesMap":
            return scr_locationRoomEntityCorpsesInstanceCreate;
        
        case "lootMap":
            return scr_locationRoomEntityLootInstanceCreate;
        
        case "doorsMap":
            return scr_locationRoomEntityDoorsInstanceCreate;
        
        case "transitionsMap":
            return scr_locationRoomEntityTransitionsInstanceCreate;
        
        case "stuffMap":
            return scr_locationRoomEntityStuffInstanceCreate;
        
        case "containersMap":
            return scr_locationRoomEntityContainersInstanceCreate;
        
        case "marksMap":
            return scr_locationRoomEntityMarksInstanceCreate;
        
        case "triggersMap":
            return scr_locationRoomEntityTriggersInstanceCreate;
        
        case "sightsMap":
            return scr_locationRoomEntitySightsInstanceCreate;
        
        case "insectsMap":
            return scr_locationRoomEntityInsectsInstanceCreate;
    }
}
