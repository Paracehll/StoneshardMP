if (x != xprevious || y != yprevious)
    visible = true;

x = scr_round_cell(mouse_x) + 13;
y = scr_round_cell(mouse_y) + 13;
grid_x = x div 26;
grid_y = y div 26;

if (prev_x != grid_x || prev_y != grid_y)
{
    prev_x = grid_x;
    prev_y = grid_y;
    is_in_fog = scr_isInFog(grid_x, grid_y, true, true);
    var _is_on_unit = false;
    var _grid_x = grid_x;
    var _grid_y = grid_y;
    
    with (o_controller)
    {
        with (ds_grid_get_ext(posgrid, _grid_x, _grid_y))
            _is_on_unit = object_is_ancestor(object_index, o_unit);
    }
    
    is_on_unit = _is_on_unit;
}

if (!is_on_unit)
    is_on_unit = position_meeting(mouse_x, mouse_y, o_unit);

target = -1;

if (!collision_point(global.guiMouseX, global.guiMouseY, c_GUI, 0, 0))
    invis = true;
else
    invis = false;

with (o_inv_slot)
{
    if (select)
    {
        other.invis = false;
        break;
    }
}

image_index = 0;
image_xscale = lerp(image_xscale, 1, 0.3);
image_yscale = image_xscale;
draw_x = lerp(draw_x, x, 0.8);
draw_y = lerp(draw_y, y, 0.8);

if ((x != xprevious || y != yprevious) && diss >= 0)
    image_xscale = 0.8;

var _previousId = i_id;
i_id = scr_cursor_get_pointed_instance();

if (i_id != -4)
{
    if (!instance_is_array(i_id, target_array))
    {
        i_id = -4;
    }
    else
    {
        var _is_broken = instance_is(i_id, 5333);
        
        if (_is_broken && !i_id.can_broke)
            i_id = -4;
        
        if (!_is_broken && instance_is(i_id, 5285) && i_id.is_c_broken && !instance_is(i_id, 7036) && !instance_is(i_id, 5332))
        {
            if (!global.attack_mode_on || !i_id.can_broke)
                i_id = -4;
        }
    }
}

if (!i_id || i_id != _previousId)
    path = -4;

if (i_id)
{
    if (!path && !alarm[1] && !position_meeting(global.guiMouseX, global.guiMouseY, c_GUI))
    {
        path = scr_get_path_mp_new(i_id);
        alarm[1] = 10;
    }
}
