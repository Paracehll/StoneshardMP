event_inherited();

if (can_broke)
{
    x = scr_round_cell(x) + 13;
    y = scr_round_cell(y) + 13;
    event_perform_object(c_broken, ev_destroy, 0);
    
    if (is_execute)
    {
        scr_loot_drop_saved();
    }
    else if (loot_script_key != "")
    {
        random_set_seed(scr_containerGenerateSeed(grid_x, grid_y));
        scr_loot_from_tables(loot_script_key, loot_script_tier, true);
        randomize();
    }
}

instance_destroy(highsign);
