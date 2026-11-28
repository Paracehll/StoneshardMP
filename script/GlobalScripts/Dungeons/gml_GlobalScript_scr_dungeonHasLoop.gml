function scr_dungeonHasLoop(arg0)
{
    if (arg0.DungeonType == "Bastion")
        return true;
    
    if (arg0.DungeonType != "Crypt" || arg0.Tier == 1 || arg0.CurrentFloor != 1)
        return false;
    
    return irandom(1);
}
