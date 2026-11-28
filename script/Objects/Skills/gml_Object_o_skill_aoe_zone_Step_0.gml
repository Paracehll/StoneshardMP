if (!is_square)
{
    if (instance_exists(main_owner) && instance_exists(owner) && !is_activate)
    {
        var _target = 6999;
        
        if (!owner_is_player)
            _target = main_owner.target;
        
        var _xx = owner.x;
        var _yy = owner.y;
        
        if (!is_line_pattern && instance_exists(_target))
        {
            var _side = scr_side_point_target(main_owner.x div 26, main_owner.y div 26, _target.x div 26, _target.y div 26);
            
            if (owner == main_owner && is_start_shift)
            {
                _xx -= _side[0];
                _yy -= _side[1];
            }
            
            var _target_x = _target.x;
            var _target_y = _target.y;
            
            if (scr_tile_distance_min(_target, main_owner) > 1)
            {
                _target_x += _side[0];
                _target_y += _side[1];
            }
            
            if (main_owner == 5376)
                angle = ((((point_direction(_target_x, _target_y, main_owner.x, main_owner.y) + 22.5) div 45) * 45) - 180) + shift_angle;
            else if (main_owner.is_poly_cell)
                angle = ((((point_direction(_target_x, _target_y, main_owner.x, main_owner.y) + 22.5) div 45) * 45) - 180) + shift_angle;
            else
                angle = ((((point_direction(_target_x, _target_y, main_owner.x, main_owner.y) + 22.5) div 45) * 45) - 180) + shift_angle;
            
            x = scr_round_cell(_xx + lengthdir_x(len_shift, angle)) + 13;
            y = scr_round_cell(_yy + lengthdir_y(len_shift, angle)) + 13;
        }
        else
        {
            _target = 6999;
            
            if (instance_exists(owner_target))
                _target = owner_target;
            else if (!owner_is_player)
                _target = main_owner.target;
            
            if (instance_exists(_target))
            {
                if (scr_tile_distance(main_owner, _target) == 2 && owner != main_owner)
                {
                    x = scr_round_cell(_target.x) + 13;
                    y = scr_round_cell(_target.y) + 13;
                }
                else
                {
                    var _side = scr_side_point_target(main_owner.x div 26, main_owner.y div 26, _target.x div 26, _target.y div 26);
                    x = owner.x - _side[0];
                    y = owner.y - _side[1];
                }
            }
        }
        
        image_index = scr_autotiling();
    }
}
else if (is_moving && instance_exists(owner) && instance_exists(main_owner))
{
    if (owner_is_player && instance_exists(o_floor_target))
    {
        if (!is_activate)
        {
            x = o_floor_target.x + shift_x;
            y = o_floor_target.y + shift_y;
        }
        
        if (target_group != -4)
        {
            visible = false;
            var target = scr_tile_get_instance(o_floor_target.x, o_floor_target.y, 0, 0);
            
            if (instance_exists(target))
            {
                if (target.object_index == target_group || object_is_ancestor(target.object_index, target_group))
                    visible = true;
            }
        }
    }
    else if (main_owner.object_index != o_ancientTroll && !object_is(spell, 5513))
    {
        var _target = main_owner.target;
        
        if (instance_exists(_target))
        {
            x = _target.x + shift_x;
            y = _target.y + shift_y;
        }
    }
}
else
{
    is_execute = true;
}

var out = true;

if (owner_is_player)
{
    var col = instance_position(x, y, o_abstract_stuff);
    
    if (col && col.can_broke)
        out = false;
    
    if (invisible)
        sprite_index = s_tile_aoe_border;
    else if (!position_meeting(x, y, o_aoe_range) && !is_execute)
        sprite_index = s_tile_indicator_stripes;
    else
        sprite_index = s_aoe_indicator;
}
else
{
    out = false;
}

if (!is_activate && instance_exists(o_controller))
{
    if (scr_pat_prototype(x, y, 0, 0) && out && !ds_grid_get_ext(o_controller.posgrid, x div 26, y div 26))
        x = -2900;
}

grid_x = x div 26;
grid_y = y div 26;

if (!owner_is_player && is_visisble_lock)
{
    image_xscale = 0;
    image_yscale = 0;
}
else
{
    image_xscale = 1;
    image_yscale = 1;
}
