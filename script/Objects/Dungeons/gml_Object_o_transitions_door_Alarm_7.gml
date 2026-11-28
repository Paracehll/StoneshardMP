if (instance_exists(o_player))
{
    if (o_player.alarm[4])
    {
        alarm[7] = o_player.alarm[4];
        exit;
    }
    
    if (ds_list_empty(o_player.lock_turn) && o_player.HP >= 1 && !instance_exists(o_dialogue) && scr_tile_distance(id, 5376) <= 1)
    {
        with (o_db_ghost_mark)
            event_user(1);
        
        with (o_summoned_entity)
            HP = 0;
        
        with (o_runic_boulder)
        {
            last_attacker = -4;
            event_user(3);
        }
        
        instance_destroy(o_wormhole_mark);
        
        with (o_inv_switch)
            alarm[2] = 5;
        
        event_perform(ev_alarm, 5);
        scr_enemyTransitListFill(id, can_transit_enemy);
        
        if (overlay == -4 || !instance_exists(overlay))
        {
            scr_smoothRoomChange(target, [4], -1, true);
        }
        else
        {
            with (scr_smoothRoomChange(target, [4], -1, false))
                overlay = other.overlay;
        }
        
        global.position_tag = position_tag;
    }
    else
    {
        with (overlay)
            event_perform(ev_other, ev_room_start);
    }
}
