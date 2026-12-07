if (is_player(target))
{
    if (scr_instance_exists_in_list(5921, o_player.buffs))
    {
        destroy_anim = false;
        actionsLogDrop = false;
        instance_destroy();
        exit;
    }
}

event_inherited();

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "Toxicity_Change", -4);
    ds_map_add(other.data, "Thirst_Change", 8);
    ds_map_add(other.data, "Hunger_Change", 8);
    scr_stop_player();
    
    if (is_player())
    {
        scr_psy_change("MoraleSituational", -2);
        scr_psy_change("MoraleDiet", -2);
        
        with (o_db_hunger0)
            instance_destroy();
        
        with (o_temp_incr_atr)
        {
            if (object_is_ancestor(source, o_inv_food_parent) && is_player(target))
                instance_destroy();
        }
    }
}
