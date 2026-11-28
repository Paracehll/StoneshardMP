function scr_set_startcast(arg0 = -4)
{
    if (arg0 == -4)
        arg0 = scr_get_value_Dmap(other.skill, "Start_Cast", other.map_skills);
    
    if (object_is_ancestor(object_index, o_spellbirth))
    {
        var _sprite = __asset_get_index(arg0 + "cast");
        
        if (_sprite)
        {
            sprite_index = _sprite;
            scr_set_lt();
        }
    }
    else
    {
        with (instance_create_depth(x, y, 0, o_startcast_loop))
        {
            startcast_sprite_tag = arg0;
            event_user(0);
            state = "cancel";
        }
    }
}
