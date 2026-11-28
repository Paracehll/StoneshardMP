function scr_dungeonGeneratorVersionValidator(arg0, arg1)
{
    var _isGoodVersion = true;
    var _saveGenerationVersion = (0 || global.playerGridX == -4) ? global.generatorVersionPrologue : scr_globaltile_dungeon_get("generatorVersion", arg0, arg1, "N/A");
    var _generatorVersion = "5<5<5<5<5";
    
    if (_saveGenerationVersion != "N/A" && _generatorVersion != _saveGenerationVersion)
    {
        var bastionId = 0;
        var proseliteId = 1;
        var cryptId = 2;
        var caveId = 3;
        var prologueId = 4;
        var dungeonVersionArray = string_split(_generatorVersion, "<", true, 5);
        var dungeonSaveVersionArray = string_split(_saveGenerationVersion, "<", true, 5);
        var currentType = (0 || global.playerGridX == -4) ? "Church" : scr_globaltile_dungeon_get("dungeon_type", arg0, arg1);
        
        switch (currentType)
        {
            case "Bastion":
                if (instance_exists(o_dungeon_controller) && settings.QuestType == "bastion_StolenGoods")
                    _isGoodVersion = dungeonVersionArray[bastionId] == dungeonSaveVersionArray[bastionId];
                else
                    _isGoodVersion = true;
                
                break;
            
            case "Catacombs":
                _isGoodVersion = dungeonVersionArray[proseliteId] == dungeonSaveVersionArray[proseliteId];
                break;
            
            case "Crypt":
                _isGoodVersion = dungeonVersionArray[cryptId] == dungeonSaveVersionArray[cryptId];
                break;
            
            case "Cave":
                _isGoodVersion = dungeonVersionArray[caveId] == dungeonSaveVersionArray[caveId];
                break;
            
            case "Church":
                _isGoodVersion = dungeonVersionArray[prologueId] == dungeonSaveVersionArray[prologueId];
                break;
        }
        
        if (!_isGoodVersion)
            scr_globaltile_dungeon_set("generatorVersion", _generatorVersion, arg0, arg1);
        
        return _isGoodVersion;
    }
    
    return true;
}
