function scr_is_in_dungeon(arg0 = false)
{
    if (arg0)
    {
        if (room == r_AbadonedVillage_WellCave)
            return true;
    }
    
    return global.floor_counter != 0;
}
