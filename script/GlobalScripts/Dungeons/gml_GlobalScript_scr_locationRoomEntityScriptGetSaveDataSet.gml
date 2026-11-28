function scr_locationRoomEntityScriptGetSaveDataSet(arg0)
{
    switch (arg0)
    {
        case "mobsMap":
            return scr_locationRoomEntityMobsSaveDataSet;
        
        case "npcMap":
            return scr_locationRoomEntityNpcSaveDataSet;
        
        case "corpsesMap":
            return scr_locationRoomEntityCorpsesSaveDataSet;
        
        case "lootMap":
            return scr_locationRoomEntityLootSaveDataSet;
        
        case "doorsMap":
            return scr_locationRoomEntityDoorsSaveDataSet;
        
        case "transitionsMap":
            return scr_locationRoomEntityTransitionsSaveDataSet;
        
        case "stuffMap":
            return scr_locationRoomEntityStuffSaveDataSet;
        
        case "containersMap":
            return scr_locationRoomEntityContainersSaveDataSet;
        
        case "marksMap":
            return scr_locationRoomEntityMarksSaveDataSet;
        
        case "triggersMap":
            return scr_locationRoomEntityTriggersSaveDataSet;
        
        case "sightsMap":
            return scr_locationRoomEntitySightsSaveDataSet;
        
        case "insectsMap":
            return scr_locationRoomEntityInsectsSaveDataSet;
    }
}
