function scr_dungeon_settings_faction_get(arg0)
{
    var _faction = "Brigand";
    
    switch (arg0.DungeonType)
    {
        case "Bastion":
            _faction = "Brigand";
            break;
        
        case "Crypt":
            _faction = "Undead";
            break;
        
        case "Catacombs":
            _faction = "Vampire";
            break;
        
        case "Cave":
            _faction = "Undead";
            break;
        
        case "Church":
            _faction = "Vampire";
            break;
    }
    
    return _faction;
}
