function scr_unitTurnEvents(arg0)
{
    if (!is_delete)
    {
        if (!instance_exists(o_player) || !o_player.forceAllTurn)
            scr_unit_regen();
        
        movingIsDone = false;
        
        if (!arg0)
            scr_states_duration_dec(id, false);
        
        if (stats_is_change)
        {
            scr_atr_calc(id);
            stats_is_change = false;
        }
    }
    
    if (!is_delete)
    {
        if (!isGroundLockTurn)
        {
            event_user(0);
            
            if (!scr_instance_exists_in_list(361))
                scr_map_kd_decrease();
        }
        else
        {
            isGroundLockTurn = false;
            scr_dbImmobilizedImpact(id);
        }
    }
    
    if (!is_delete)
    {
        scr_pain_decrease(false);
        var _grid_x = xx div 26;
        var _grid_y = yy div 26;
        
        if (xPreviousTurn == _grid_x && yPreviousTurn == _grid_y)
            scr_backfire_damage_change(id, -10);
        
        xPreviousTurn = _grid_x;
        yPreviousTurn = _grid_y;
        scr_actionsLogBleeding();
        scr_unitTurnGetDamageFromTileMark(false);
        
        if (HP >= 1)
        {
            counterattack_target = -4;
            
            if (stats_is_change)
            {
                scr_atr_calc(id);
                stats_is_change = false;
            }
        }
    }
}
