if (!contract_check_enemy_exists())
{
    ds_list_set(floor_is_clear_list, global.floor_counter - 1, true);
    
    if (ds_list_find_index(floor_is_clear_list, 0) == -1)
    {
        scr_notify("Clean");
        instance_destroy();
    }
}
