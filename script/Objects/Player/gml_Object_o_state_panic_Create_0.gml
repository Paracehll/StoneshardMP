event_inherited();
scr_states_atr("o_state_panic");
need_info = 0;
actionsLogType = "panic";
actionsLogDrop = false;
triggerMacro = "TrigLowHP";
stateMacro = "Panic";
stateMoraleSanity = "LowMoraleHighSanity";
isCanDropWeapon = true;

panicBaseStatsUpdate = function()
{
    var _enemy_count = 0;
    
    with (o_enemy)
    {
        if (visible && scr_isMobAgred(id))
            _enemy_count++;
    }
    
    ds_map_set(data, "Spells_Energy_Cost", -(10 * _enemy_count));
    ds_map_set(data, "Skills_Energy_Cost", -(10 * _enemy_count));
    ds_map_set(data, "Morale_Change", -(1 * _enemy_count));
};
