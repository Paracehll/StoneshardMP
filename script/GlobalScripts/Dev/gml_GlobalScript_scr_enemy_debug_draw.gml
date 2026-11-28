function scr_enemy_debug_draw()
{
    var vx = camera_get_view_x(view_camera[0]);
    var vy = camera_get_view_y(view_camera[0]);
    var vw = camera_get_view_width(view_camera[0]);
    var vh = camera_get_view_height(view_camera[0]);
    var vx2 = vx + vw;
    var vy2 = vy + vh;
    
    for (var i = -1; i <= 1; i++)
    {
        for (var j = -1; j <= 1; j++)
        {
            var _x = (grid_x + i) * 26;
            var _y = (grid_y + j) * 26;
            var v = moore_cells[1 + i][1 + j];
            draw_text(_x, _y, string(v));
        }
    }
    
    var _path_count = path_get_number(temppath);
    
    for (var i = 0; i < _path_count; i++)
        draw_circle(path_get_point_x(temppath, i), path_get_point_y(temppath, i), 3, false);
    
    draw_set_color(c_red);
    _path_count = path_get_number(temppath_b);
    
    for (var i = 0; i < _path_count; i++)
        draw_circle(path_get_point_x(temppath_b, i), path_get_point_y(temppath_b, i) + 4, 3, false);
    
    draw_set_color(c_white);
    var _id = id;
    draw_set_alpha(0.5);
    
    with (o_unit)
    {
        if (x < vx || y < vy || x > vx2 || y > vy2)
            continue;
        
        if (_id == id)
            continue;
        
        var is_vis = scr_enemy_line_of_sight(_id, grid_x, grid_y, _id.los_flags);
        var _dist = scr_tile_distance_math(id, _id);
        var _dist2 = scr_tile_distance(id, _id);
        var _color = 255;
        
        if (is_vis && _dist2 <= _id.VSN)
            _color = 65280;
        
        draw_set_color(_color);
        draw_line_width((_id.los_dbg_x1 * 26) + 13, (_id.los_dbg_y1 * 26) + 13, (_id.los_dbg_x2 * 26) + 13, (_id.los_dbg_y2 * 26) + 13, 2);
        draw_text((lerp(_id.los_dbg_x1, _id.los_dbg_x2, 0.5) * 26) + 13, (lerp(_id.los_dbg_y1, _id.los_dbg_y2, 0.5) * 26) + 13 + 16, string(_dist) + "/" + string(_dist2));
    }
    
    draw_set_color(c_white);
    draw_set_alpha(1);
    scr_unit_FOV_debug_draw();
    
    if (instance_exists(target))
    {
        draw_set_color(c_blue);
        draw_set_alpha(0.5);
        draw_line_width(x + 4, y + 4, target.x + 4, target.y + 4, 2);
        draw_text(target.x, target.y - 24, object_get_name(target.object_index));
        draw_set_color(c_white);
        draw_set_alpha(1);
    }
    else
    {
        draw_set_color(c_red);
        draw_set_alpha(0.5);
        draw_text(x, y - 32, "no target");
        draw_set_color(c_white);
        draw_set_alpha(1);
    }
    
    var _halign = draw_get_halign();
    var _valign = draw_get_valign();
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    var _names = variable_struct_get_names(enemy_skills_map);
    var _count = array_length(_names);
    var _string = "";
    
    var _skill_draw_text = function(arg0, arg1, arg2)
    {
        draw_set_color(c_black);
        draw_text_transformed(arg0 + 1, arg1 + 1, arg2, 0.5, 0.5, 0);
        draw_set_color(c_white);
        draw_text_transformed(arg0, arg1, arg2, 0.5, 0.5, 0);
    };
    
    if (_count == 0)
    {
        _string = "У врага нет приоритетов скиллов";
        _skill_draw_text(x, y + 64, _string);
    }
    else
    {
        var _priority = "";
        var _extra_priority = "";
        var _use_or_not = "";
        var _is_choosed = "";
        
        for (var i = 0; i < _count; i++)
        {
            var _name = _names[i];
            var _priority_data = variable_struct_get(enemy_skills_map, _name);
            
            with (_priority_data)
            {
                _string += (_name + "\n");
                _priority += ("priority = " + string(priority) + "\n");
                _extra_priority += ("extra_priority = " + string(extra_validate) + "\n");
                _use_or_not += ("use_or_not = " + string(use_or_not) + "\n");
                _is_choosed += ("is_skill_choosed = " + string(is_choosed) + "\n");
            }
        }
        
        var _draw_width = 500;
        var _draw_step = _draw_width / 5;
        _draw_x = x - (_draw_width / 2);
        _skill_draw_text(_draw_x, y + 64, _string);
        _draw_x += _draw_step;
        _skill_draw_text(_draw_x, y + 64, _priority);
        _draw_x += _draw_step;
        _skill_draw_text(_draw_x, y + 64, _extra_priority);
        _draw_x += _draw_step;
        _skill_draw_text(_draw_x, y + 64, _use_or_not);
        _draw_x += _draw_step;
        _skill_draw_text(_draw_x, y + 64, _is_choosed);
    }
    
    var _priority_array = enemy_priority_array;
    _count = array_length(_priority_array);
    var _draw_x = x - 300;
    var _draw_y = y - 32;
    _string = "";
    
    if (_count > 0)
    {
        for (var i = 0; i < _count; i++)
        {
            if (instance_exists(_priority_array[i][0]))
            {
                _string += object_get_name(_priority_array[i][0].object_index);
                _string += ("    приоритет = " + string(_priority_array[i][1]));
                _string += "\n";
            }
        }
    }
    else
    {
        _string = "У врага нет целей с приоритетами";
    }
    
    _skill_draw_text(_draw_x, _draw_y, _string);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    var _list = trap_found_list;
    
    with (o_trap)
    {
        var _is_found = ds_list_find_index(_list, id) != -1;
        var _text;
        
        if (_is_found)
        {
            draw_set_color(c_lime);
            _text = "found";
        }
        else
        {
            draw_set_color(c_red);
            _text = "not found";
        }
        
        draw_text_transformed(lerp(bbox_left, bbox_right, 0.5), lerp(bbox_top, bbox_bottom, 0.5), _text, 0.5, 0.5, 0);
    }
    
    draw_set_color(c_white);
    draw_set_halign(_halign);
    draw_set_valign(_valign);
}
