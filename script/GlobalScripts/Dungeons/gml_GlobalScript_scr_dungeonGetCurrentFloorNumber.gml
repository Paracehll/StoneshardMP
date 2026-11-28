function scr_dungeonGetCurrentFloorNumber()
{
    return (variable_global_exists("floor_counter") && global.floor_counter > 0) ? global.floor_counter : 1;
}
