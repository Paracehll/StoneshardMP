if (!is_execute)
{
    scr_random_speech("container");
    scr_noise_produce(scr_noise_container(id), grid_x, grid_y);
    
    with (scr_container_create(4756))
    {
        random_set_seed(scr_containerGenerateSeed(other.grid_x, other.grid_y));
        script_execute(other.loot_script, other.loot_script_key, other.loot_script_tier);
        randomize();
    }
    
    if (object_index == o_tomb || object_index == o_tomb_horizontal || object_index == o_cryptcoffinspecial || object_index == o_cryptcoffinspecial02 || object_index == o_cryptcoffinspecial03)
        scr_characterStatsUpdateAdd("raidedTombs", 1);
    else
        scr_characterStatsUpdateAdd("openedContainers", 1);
    
    if (instance_is(id, 8014) || object_index == o_cryptcoffinspecial || object_index == o_skeletonloot || object_index == o_cryptcoffinhero01 || object_index == o_cryptcoffinhero02)
        scr_psy_change("SanitySituational", -0.2, "container " + object_get_name(object_index));
    
    is_execute = true;
    
    if (hasOwner)
    {
        with (o_inv_slot)
        {
            var _item = id;
            
            if (owner.object_index == o_container)
            {
                with (_item)
                    scr_inv_atr_set("HasOwner", UnknownEnum.Value_1);
            }
        }
    }
}
else
{
    event_user(5);
}

enum UnknownEnum
{
    Value_1 = 1
}
