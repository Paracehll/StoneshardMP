function scr_stateEntranceRewind_CanTransition()
{
    if (!is_o_enemy_ancestor)
        return false;
    
    if (is_o_NPC_ancestor)
        return false;
    
    if (scr_is_enemy_transit())
        return false;
    
    if (!ds_list_empty(lock_turn))
        return false;
    
    if (instance_exists(o_BlackTablet_ritual_controller) && object_is(object_index, 3883))
        return false;
    
    var _id = id;
    var _VSN = currentVSN;
    var _enemy_near = false;
    
    with (o_enemy)
    {
        if (scr_tile_distance(id, _id) < _VSN && scr_unit_target_is_enemy(id, _id))
        {
            _enemy_near = true;
            break;
        }
    }
    
    if (_enemy_near)
        return false;
    
    return true;
}
