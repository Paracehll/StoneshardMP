function scr_dungeonHasAlchemy(arg0)
{
    if (arg0.DungeonType != "Catacombs" || arg0.CurrentFloor != 1)
        return false;
    
    return irandom(1);
}
