function scr_locationRoomEntityScriptGetSaveDataGet(arg0)
{
    switch (arg0)
    {
        case "mobsMap":
            return scr_locationRoomEntityMobsSaveDataGet;
        
        case "npcMap":
            return scr_locationRoomEntityNpcSaveDataGet;
        
        case "corpsesMap":
            return scr_locationRoomEntityCorpsesSaveDataGet;
        
        case "lootMap":
            return scr_locationRoomEntityLootSaveDataGet;
        
        case "doorsMap":
            return scr_locationRoomEntityDoorsSaveDataGet;
        
        case "transitionsMap":
            return scr_locationRoomEntityTransitionsSaveDataGet;
        
        case "stuffMap":
            return scr_locationRoomEntityStuffSaveDataGet;
        
        case "containersMap":
            return scr_locationRoomEntityContainersSaveDataGet;
        
        case "marksMap":
            return scr_locationRoomEntityMarksSaveDataGet;
        
        case "triggersMap":
            return scr_locationRoomEntityTriggersSaveDataGet;
        
        case "sightsMap":
            return scr_locationRoomEntitySightsSaveDataGet;
        
        case "insectsMap":
            return scr_locationRoomEntityInsectsSaveDataGet;
    }
}
