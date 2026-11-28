function scr_dungeonHasKitchen(arg0)
{
    if (arg0.DungeonType != "Bastion")
        return false;
    
    return irandom(1);
}
