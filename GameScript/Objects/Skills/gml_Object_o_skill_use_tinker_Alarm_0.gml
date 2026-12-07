if (!parent || instance_exists(o_container_parent))
{
    event_user(15);
}
else
{
    var _can_use = true;
    
    with (o_player)
        scr_setside(other.door);
    
    with (door)
    {
        if (object_is_ancestor(object_index, o_abstract_stuff))
        {
            if (isQuest)
                _can_use = false;
            
            if (LVL == 100)
                _can_use = false;
            else
                scr_npc_disorder();
        }
        
        if (object_is_ancestor(object_index, o_villageDoorsEnter))
        {
            if (LVL >= 100)
            {
                with (o_player)
                    scr_random_speech("door_barred", 100, id);
                
                _can_use = false;
            }
            else
            {
                scr_npc_disorder();
            }
        }
        
        if (object_is_ancestor(object_index, o_trap))
        {
            if (is_disarm)
                _can_use = false;
        }
    }
    
    if (_can_use)
    {
        var _parent = scr_search_inventory_instance_by_data(parent);
        
        if (_parent == -4)
            scr_characterStatsConsumUse(ds_map_find_value(parent, "idName"));
        else
            scr_characterStatsConsumUse(ds_map_find_value(_parent.data, "idName"));
        
        with (scr_effect_create(2175, 10))
        {
            door = other.door;
            parent = other.parent;
        }
        
        scr_actionsLog("crowbarStart", [scr_actionsLogGetName(5376), scr_actionsLogGetName(door)]);
        
        with (_parent)
        {
            sh_diss = 200;
            break;
        }
        
        event_user(15);
    }
    else
    {
        event_user(15);
    }
}
