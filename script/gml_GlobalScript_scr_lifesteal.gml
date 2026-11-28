function scr_lifesteal(arg0, arg1, arg2 = Lifesteal)
{
    if (instance_exists(arg1) && arg1.Lifesteal_Immunity)
        return 0;
    
    if (object_is(object_index, 3805) && !ai_is_on && object_index != o_astral_phantasm)
        return 0;
    
    var _HP = math_round((arg2 * 0.01 * arg0 * Healing_Received) / 100);
    var _maxHP = math_round((max_hp * Health_Threshold) / 100);
    var _newHP = min(_maxHP, max(0, _HP + HP));
    
    if (_newHP > HP)
    {
        var _stealerVisible = scr_actionsLogVisible(id);
        var _targetVisible = scr_actionsLogVisible(arg1);
        var _differenceHP = floor(_newHP - HP);
        
        if (_stealerVisible)
        {
            scr_damage_info(id, string(_differenceHP), 0, make_colour_rgb(114, 222, 142));
            scr_actionsLog("healthRestore", [scr_actionsLogGetName(id), _differenceHP, scr_colorTextStringColorTagApply(scr_actionsLogGetWord("lifeSteal"), "~w~")]);
        }
        
        if (_targetVisible)
        {
            with (arg1)
                instance_create_depth(x, y - 4, 0, o_lifesteal);
        }
        
        if (_stealerVisible || _targetVisible)
            scr_audio_play_at(choose(2013, 2014));
    }
    
    HP = _newHP;
}
