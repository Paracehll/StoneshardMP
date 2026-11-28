function scr_skillUIPointTarget()
{
    var _mx = mouse_x;
    var _my = mouse_y;
    var _x = _mx div 26;
    var _y = _my div 26;
    var _en = scr_cursor_get_pointed_unit();
    var _cur = (instance_exists(_en) && _en.is_unit_o_NPC_like) ? 12584 : 2131;
    
    with (o_skill_tile_indicator)
    {
        if (image_alpha != 1)
        {
            _cur = 2136;
            
            with (o_controller)
                event_user(2);
        }
    }
    
    var _is_line_draw = true;
    var _height_scale = 0;
    
    if (object_index == o_skill_attack_mode_shot || object_index == o_skill_throw_item || object_index == o_skill_pierce_through_missile || object_index == o_skill_long_range_shot)
        _height_scale = 1;
    
    if (object_index == o_skill_mana_crystal || object_index == o_skill_astral_phantasm || object_index == o_skill_set_bed_use || object_index == o_skill_set_dummy || object_index == o_skill_set_campfire || object_index == o_skill_set_trap)
        _is_line_draw = false;
    
    if (_cur != 2136 && global.UI_is_on && _is_line_draw)
    {
        with (o_player)
        {
            if (max(abs(_x - global.__shoot_mode_x), abs(_y - global.__shoot_mode_y)) >= 5)
            {
                global.__shoot_mode_x = _x;
                global.__shoot_mode_y = _y;
            }
            
            global.__shoot_mode_x = lerp(global.__shoot_mode_x, _x, 0.8);
            global.__shoot_mode_y = lerp(global.__shoot_mode_y, _y, 0.8);
            scr_wave_line_draw(x, y - 8, (global.__shoot_mode_x + 0.5) * 26, (global.__shoot_mode_y + 0.5) * 26, 1.5, 16777215, 0.5, _height_scale);
        }
    }
    
    return _cur;
}

global.__shoot_mode_x = -1;
global.__shoot_mode_y = -1;
