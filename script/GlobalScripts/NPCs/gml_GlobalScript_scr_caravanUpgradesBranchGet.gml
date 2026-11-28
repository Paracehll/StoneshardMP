function scr_caravanUpgradesBranchGet(arg0)
{
    switch (arg0)
    {
        case "Cooking":
            return ["Firepit", "Workbench", "Pot", "Alchemy", "Foraging", "Coop", "Spices"];
        
        case "Resting":
            var _raceKey = scr_atr("raceKey");
            var _raceUpgradeKey = "N/A";
            
            if (_raceKey == "Dwarf")
                _raceUpgradeKey = "ShrineDwarf";
            else if (_raceKey == "Elf")
                _raceUpgradeKey = "ShrineElf";
            else
                _raceUpgradeKey = "ShrineHuman";
            
            return ["Tent1", "Tent2", "Tent3", _raceUpgradeKey, "Dummy", "Incense", "Herbs"];
        
        case "Logistics":
            return ["Horses1", "Horses2", "Horses3", "Wheels1", "Wheels2", "Wheels3", "Chest1", "Chest2", "Chest3", "Chest4"];
        
        case "Communications":
            return ["Flagpole", "Pigeon", "Network", "Rep", "Info", "Trade"];
    }
    
    return [];
}
