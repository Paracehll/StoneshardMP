if (!instance_exists(o_container_parent))
{
    var _chest_id = id;
    
    with (scr_container_create(4756))
    {
        random_set_seed(scr_containerGenerateSeed(_chest_id.grid_x, _chest_id.grid_y));
        script_execute(_chest_id.loot_script, _chest_id.loot_script_key, _chest_id.loot_script_tier);
        randomize();
        
        if (global.is_devinfo)
        {
            if (_chest_id.loot_script != scr_loot_from_tables)
                scr_random_speech("loot script: " + script_get_name(_chest_id.loot_script), 100, 5376, true);
        }
        
        if (_chest_id.hasOwner)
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
}

enum UnknownEnum
{
    Value_1 = 1
}
