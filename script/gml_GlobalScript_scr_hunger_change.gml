function scr_hunger_change(arg0)
{
    with (o_player)
    {
        var change = arg0;
        
        if (change > 0)
        {
            change = arg0 * (1 - (Hunger_Resistance / 100));
            
            if (instance_exists(o_pass_skill_asceticism) && o_pass_skill_asceticism.is_open)
                change *= 0.9;
        }
        
        scr_atr_incr("Hunger", change);
        
        if (scr_atr("Hunger") > 100)
            scr_atr_set("Hunger", 100);
    }
    
    if (!((instance_exists(o_UIP_hunger) || instance_exists(o_db_hunger)) || global.hungerbuff == 0) && scr_atr("Hunger") >= 1)
    {
        var _hunger_indicator = instance_create_depth(-5000, -5000, 0, o_UIP_hunger);
        _hunger_indicator.target = 5376;
        _hunger_indicator.owner = 5376;
        _hunger_indicator.duration = round(scr_atr("Hunger")) + 1;
        _hunger_indicator.have_duration = false;
        _hunger_indicator.guiVisibility = false;
        _hunger_indicator.persistent = false;
        
        with (o_player)
            ds_list_add(buffs, _hunger_indicator);
    }
}
