function scr_dungeonFloorSeedSet()
{
    random_set_seed(floorSeed);
    __show_debug_message("Dungeon seed set to " + string(random_get_seed()));
}
