function scr_dungeonSetSettings(arg0 = false)
{
    var _contract = scr_globaltile_dungeon_get("contract_map");
    var _settings = new ctr_dungeonSetting();
    _settings.CurrentFloor = scr_dungeonGetCurrentFloorNumber();
    _settings.Seed = string(globalSeed);
    _settings.QuestType = (_contract != -4) ? scr_contract_get(_contract, "contract_id") : "Boss";
    _settings.Tier = scr_globaltile_dungeon_get("dungeon_tier", global.playerGridX, global.playerGridY, 1);
    _settings.Modification = scr_globaltile_dungeon_get("dungeon_modification", global.playerGridX, global.playerGridY, "N/A");
    _settings.FloorNumber = (0 || global.playerGridX == -4) ? 4 : scr_globaltile_dungeon_get("dungeon_amountFloors", global.playerGridX, global.playerGridY, 1);
    _settings.NPCType = scr_globaltile_dungeon_get("NPC_Type", global.playerGridX, global.playerGridY, -4);
    _settings.DungeonType = (0 || global.playerGridX == -4) ? "Church" : scr_globaltile_dungeon_get("dungeon_type");
    _settings.DungeonClass = (0 || global.playerGridX == -4) ? "Church" : scr_globaltile_get("Class");
    _settings.HasSecretRoom = (arg0 || (0 || global.playerGridX == -4)) ? false : scr_dungeonHasSecretRoom(_settings);
    _settings.HasLoop = (arg0 || (0 || global.playerGridX == -4)) ? false : scr_dungeonHasLoop(_settings);
    _settings.HasLibrary = (arg0 || (0 || global.playerGridX == -4)) ? false : scr_dungeonHasLibrary(_settings);
    _settings.HasAlchemy = (arg0 || (0 || global.playerGridX == -4)) ? false : scr_dungeonHasAlchemy(_settings);
    _settings.HasKitchen = (arg0 || (0 || global.playerGridX == -4)) ? false : scr_dungeonHasKitchen(_settings);
    _settings.HasKennel = (arg0 || (0 || global.playerGridX == -4)) ? false : scr_dungeonHasKennel(_settings);
    _settings.HasArmory = (arg0 || (0 || global.playerGridX == -4)) ? false : scr_dungeonHasArmory(_settings);
    _settings.RoomsNumbers = scr_dungeonCreateParameters(_settings, arg0);
    
    if (arg0)
    {
        var _customSettingArray = scr_dungeonGetTypeByPrefix(global.customDungeonSetting[0]);
        _settings.DungeonType = _customSettingArray[0];
        _settings.CurrentFloor = _customSettingArray[1];
    }
    
    switch (_settings.DungeonType)
    {
        case "Crypt":
            _settings.FloorSprite = 10209;
            _settings.LightColor = (_settings.CurrentFloor == 1) ? [72, 128, 112] : [72, 128, 112];
            break;
        
        case "Bastion":
            _settings.FloorSprite = 10378;
            _settings.LightColor = (_settings.CurrentFloor == 1) ? [50, 60, 129] : [50, 60, 129];
            break;
        
        case "Catacombs":
            _settings.FloorSprite = (_settings.CurrentFloor == 1) ? 13030 : 10606;
            _settings.LightColor = (_settings.CurrentFloor == 1) ? [123, 66, 66] : [97, 35, 35];
            break;
        
        case "Church":
            _settings.FloorSprite = (_settings.CurrentFloor == 1) ? 10606 : 13030;
            _settings.LightColor = (_settings.CurrentFloor == 1) ? [97, 35, 35] : [123, 66, 66];
            break;
        
        case "Cave":
            _settings.FloorSprite = 9437;
            _settings.LightColor = (_settings.CurrentFloor == 1) ? [62, 73, 72] : [62, 73, 72];
            break;
    }
    
    return _settings;
}
