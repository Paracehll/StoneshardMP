function scr_dungeonSpecialRoomInit(arg0)
{
    if (variable_global_exists("__smh_scr_dungeonSpecialRoomInit"))
    {
        if (global.__smh_scr_dungeonSpecialRoomInit)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_dungeonSpecialRoomInit", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    var _questFloorKey = scr_globaltile_dungeon_get("dungeon_questFloor");
    var _modFloor = scr_globaltile_dungeon_get("dungeon_modificationFloor");
    
    switch (arg0.QuestType)
    {
        case "crypt_Manuscripts":
        case "crypt_SoulWells":
        case "catacombs_DeadBodies":
        case "catacombs_Relic":
        case "bastion_Workshops":
            _questFloorKey = "1<" + string(irandom_range(1, arg0.FloorNumber)) + "<" + string(arg0.FloorNumber);
            break;
        
        default:
            _questFloorKey = string(arg0.FloorNumber);
            break;
    }
    
    scr_globaltile_dungeon_set("dungeon_questFloor", _questFloorKey);
    
    switch (arg0.Modification)
    {
        case "trapgate":
        case "ascension":
            _modFloor = string(arg0.FloorNumber);
    }
    
    scr_globaltile_dungeon_set("dungeon_modificationFloor", _modFloor);
    
    if (arg0.HasSecretRoom)
        scr_globaltile_dungeon_set("dungeon_secretFloor", irandom_range(1, arg0.FloorNumber));
}
