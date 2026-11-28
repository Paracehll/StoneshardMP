function scr_locationRoomEntityScriptGetInstanceGetHash(arg0)
{
    switch (arg0)
    {
        case "mobsMap":
            return scr_locationRoomEntityMobsInstanceGetHash;
        
        case "npcMap":
            return scr_locationRoomEntityNpcInstanceGetHash;
        
        case "corpsesMap":
            return scr_locationRoomEntityCorpsesInstanceGetHash;
        
        case "lootMap":
            return scr_locationRoomEntityLootInstanceGetHash;
        
        case "doorsMap":
            return scr_locationRoomEntityDoorsInstanceGetHash;
        
        case "transitionsMap":
            return scr_locationRoomEntityTransitionsInstanceGetHash;
        
        case "stuffMap":
            return scr_locationRoomEntityStuffInstanceGetHash;
        
        case "containersMap":
            return scr_locationRoomEntityContainersInstanceGetHash;
        
        case "marksMap":
            return scr_locationRoomEntityMarksInstanceGetHash;
        
        case "triggersMap":
            return scr_locationRoomEntityTriggersInstanceGetHash;
        
        case "sightsMap":
            return scr_locationRoomEntitySightsInstanceGetHash;
        
        case "insectsMap":
            return scr_locationRoomEntityInsectsInstanceGetHash;
    }
}
