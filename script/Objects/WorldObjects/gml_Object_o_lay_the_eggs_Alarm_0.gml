if (instance_exists(owner) && instance_exists(target))
{
    var _back_x = owner.x - (26 * -owner.image_xscale);
    point_x = scr_round_cell(_back_x);
    point_y = scr_round_cell(owner.y);
    
    with (instance_create_depth(point_x + 13, point_y + 13, 0, o_crawler_egg_motherlay))
        event_user(10);
    
    var _array = scr_get_back_tiles(id, target, 1, 1);
    
    if (_array != -4)
    {
        with (owner)
        {
            scr_change_coordinat(_array[0], _array[1]);
            scr_temp_incr_atr("EVS", 25, 2, id, id);
            scr_skill_set_animation(6936, "jumpend", 1, 0);
        }
    }
}

event_inherited();
