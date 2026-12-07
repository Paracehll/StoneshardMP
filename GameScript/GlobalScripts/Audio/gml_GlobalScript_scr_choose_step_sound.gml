function scr_choose_step_sound(arg0 = true)
{
    var _water_swim, _water_step, _stone_step, _wood_step, _mud_step, _grass_step, _snow_step;
    
    if (arg0)
    {
        _water_swim = water_swim;
        _water_step = water_step;
        _stone_step = stone_step;
        _wood_step = wood_step;
        _mud_step = mud_step;
        _grass_step = grass_step;
        _snow_step = snow_step;
    }
    else
    {
        _water_swim = "water_swim";
        _water_step = "water_step";
        _stone_step = "stone_step";
        _wood_step = "wood_step";
        _mud_step = "mud_step";
        _grass_step = "grass_step";
        _snow_step = "snow_step";
    }
    
    var _is_ground = scr_is_ground(x, y);
    
    if (_is_ground == -1)
        return _water_swim;
    else if (_is_ground == 0)
        return _water_step;
    
    if (position_meeting(x, y, o_stone_surface))
        return _stone_step;
    else if (position_meeting(x, y, o_wood_surface))
        return _wood_step;
    else if (position_meeting(x, y, o_mud_surface))
        return _mud_step;
    
    if (instance_exists(o_controller))
    {
        if (o_controller.inhouse)
            return _wood_step;
        else if (o_controller.is_cave)
            return _stone_step;
    }
    
    if (instance_exists(o_biome_generation_controller) && !instance_exists(o_snowGenerationController))
        return _grass_step;
    
    if (instance_exists(o_snowGenerationController))
        return _snow_step;
    
    return _stone_step;
}
