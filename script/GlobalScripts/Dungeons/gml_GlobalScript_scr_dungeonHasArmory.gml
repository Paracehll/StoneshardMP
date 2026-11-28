function scr_dungeonHasArmory(arg0)
{
    if (arg0.DungeonType != "Bastion")
        return false;
    
    if (arg0.HasKennel)
        return false;
    
    if (arg0.CurrentFloor > 1)
        return irandom(1);
    else
        return irandom(1);
}
