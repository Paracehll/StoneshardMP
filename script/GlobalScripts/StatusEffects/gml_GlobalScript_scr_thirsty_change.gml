function scr_thirsty_change(arg0)
{
    with (o_player)
    {
        var _change = arg0;
        
        if (instance_exists(o_pass_skill_asceticism) && o_pass_skill_asceticism.is_open)
            _change *= 0.9;
        
        scr_atr_incr("Thirsty", _change);
        
        if (scr_atr("Thirsty") > 100)
            scr_atr_set("Thirsty", 100);
    }
    
    if (!((instance_exists(o_UIP_thirst) || instance_exists(o_db_thirst)) || global.thirstbuff == 0) && scr_atr("Thirsty") >= 1)
    {
        var _thirst_indicator = instance_create_depth(-5000, -5000, 0, o_UIP_thirst);
        _thirst_indicator.target = 5376;
        _thirst_indicator.owner = 5376;
        _thirst_indicator.duration = round(scr_atr("Thirsty")) + 1;
        _thirst_indicator.have_duration = false;
        _thirst_indicator.guiVisibility = false;
        _thirst_indicator.persistent = false;
        
        with (o_player)
            ds_list_add(buffs, _thirst_indicator);
    }
}
