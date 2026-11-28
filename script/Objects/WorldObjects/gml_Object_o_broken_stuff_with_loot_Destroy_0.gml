event_inherited();

if (loot_script != -4)
{
    random_set_seed(scr_containerGenerateSeed(grid_x, grid_y));
    loot_script();
    randomize();
}
