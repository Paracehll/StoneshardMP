function scr_player_jail_exit()
{
    var _owner = scr_glmap_getOwnerLocation();
    var _owner_x = _owner.x;
    var _owner_y = _owner.y;
    var _faction = scr_globaltile_get("Fraction", _owner_x, _owner_y);
    var _jail_time = scr_globaltile_get("playerInJailTimeMax", _owner_x, _owner_y);
    
    if (_jail_time != -4)
    {
        var _jail_rep_main = scr_globaltile_reputation_calc(15 * _jail_time);
        var _village_index = scr_globaltile_get("village_index", _owner_x, _owner_y);
        scr_globaltile_reputation_update(_jail_rep_main, global.playerGridX, global.playerGridY);
        scr_globaltile_reputation_log(scr_settlementReputationLogCreate("jail", _jail_rep_main), global.playerGridX, global.playerGridY);
    }
    
    scr_globaltile_delete("playerInJail", _owner_x, _owner_y);
    scr_globaltile_delete("playerInJailTime", _owner_x, _owner_y);
    scr_globaltile_delete("playerInJailTimeMax", _owner_x, _owner_y);
    scr_globalFractionSetCrime(_faction, 0, 0, 0);
    
    with (owner)
        state = "move_to_work";
    
    with (o_inv_slot)
        scr_item_destroy(id, false);
    
    with (o_inventory)
        scr_load_player(scr_globaltile_get("jail_loot", _owner_x, _owner_y));
    
    scr_globaltile_delete_list("jail_loot", _owner_x, _owner_y);
    
    with (o_player)
    {
        with (instance_nearest(x, y, o_door_parent))
        {
            event_user(3);
            is_lock = false;
        }
    }
}

function scr_player_jail_food()
{
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
    {
        scr_inventory_add_item(6427, id);
        scr_inventory_add_item(4999, id);
    }
    
    with (owner)
        state = "move_to_work";
}
