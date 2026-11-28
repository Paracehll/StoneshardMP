function scr_manasteal(arg0, arg1, arg2 = Manasteal)
{
    if (object_is(object_index, 3805) && !ai_is_on && object_index != o_astral_phantasm)
        return 0;
    
    var _MP = math_round(arg2 * 0.01 * arg0);
    var _maxMP = math_round((max_mp * Max_Energy_Threshold) / 100);
    var _newMP = min(_maxMP, max(0, _MP + MP));
    
    if (_newMP > MP)
    {
        var _stealerVisible = scr_actionsLogVisible(id);
        var _targetVisible = scr_actionsLogVisible(arg1);
        var _differenceMP = floor(_newMP - MP);
        
        if (_stealerVisible)
        {
            scr_damage_info(id, string(_differenceMP), 0, make_colour_rgb(23, 98, 171));
            scr_actionsLog("energyRestore", [scr_actionsLogGetName(id), _differenceMP, scr_colorTextStringColorTagApply(scr_actionsLogGetWord("energySteal"), "~w~")]);
        }
        
        with (scr_instance_exists_in_list(5149))
        {
            with (arg1)
                scr_restore_mp(id, -_differenceMP);
            
            MP_Restoration = _differenceMP;
            event_user(4);
        }
        
        if (_targetVisible)
        {
            with (arg1)
                instance_create_depth(x, y - 4, 0, o_manasteal);
        }
        
        if (_stealerVisible || _targetVisible)
            scr_audio_play_at(choose(2013, 2014));
    }
    
    MP = _newMP;
}
