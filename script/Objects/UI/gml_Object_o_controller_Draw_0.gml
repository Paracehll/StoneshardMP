scr_cursorInteractionSpriteUpdate();
var _allow = is_allow_actions();
var _cutscene = scr_is_cutscene();
var _mouseInFog = scr_isInFog(mouse_x, mouse_y, false);
var _cameraDrag = scr_camera_drag_get();
var en = -4;
var _mouse_instance = scr_cursor_get_pointed_instance();
var _mouse_on_unit = scr_mouse_on_unit() != -4;

with (o_player)
{
    var _NPC_validate = true;
    
    with (o_floor_target)
    {
        if (instance_is(i_id, 4563))
            _NPC_validate = cursor != 16321 && cursor != 2137;
        
        if (global.attack_mode_on && !instance_exists(i_id))
            _NPC_validate = false;
    }
    
    var _mouse_on_GUI = position_meeting(global.guiMouseX, global.guiMouseY, c_GUI);
    var _gui_block = false;
    
    with (o_gui_animation)
    {
        if (isBlockActions)
        {
            _gui_block = true;
            break;
        }
    }
    
    with (o_floor_target)
    {
        if (en)
        {
            if (is_on_unit && is_in_fog)
                en = -4;
        }
    }
    
    if (global.UI_is_on && instance_exists(o_Meditative_Attitude) && !o_Meditative_Attitude.is_activate && !_cutscene && !_gui_block && !_cameraDrag && !en && ds_list_empty(lock_turn) && !global.skill_select && !global.skill_activate && !instance_exists(o_screenshotSaver) && !instance_exists(o_db_crowbar))
    {
        var waypoint_alpha = 0.7;
        var dsize = 0.2;
        
        if (instance_is(_mouse_instance, 4100))
        {
            var _path = scr_get_path_mp_new(_mouse_instance);
            
            if (path_get_number(_path) > 0)
                scr_player_path_draw(_path, dsize, waypoint_alpha, 1, 0, 0, true);
            
            path_delete(_path);
        }
        else if (o_floor_target.i_id && path == -1 && !_mouse_on_GUI && _NPC_validate)
        {
            if (!_mouseInFog && !global.consoleEnabled)
            {
                drawpath = o_floor_target.path;
                
                if (drawpath)
                {
                    if (o_floor_target.invis)
                    {
                        if (path_get_number(drawpath) > 2)
                            scr_player_path_draw(drawpath, dsize, waypoint_alpha, 1, 0, 0, true);
                    }
                }
            }
        }
        else if (path == -1 && !_mouse_on_GUI)
        {
            scr_selfcell_swap(0);
            var _path_update = false;
            var _x = floor(mouse_x / o_controller.newgrid.cell_width);
            var _y = floor(mouse_y / o_controller.newgrid.cell_height);
            var _player_x = grid_x;
            var _player_y = grid_y;
            
            if (prev_mouse_path_ignore_time > 0)
            {
                prev_mouse_path_ignore_time = max(0, prev_mouse_path_ignore_time - 1);
                _path_update = false;
            }
            
            if (prev_mouse_path_ignore_time == 0 && ((prev_mouse_path_x != _x || prev_mouse_path_y != _y || prev_mouse_path_player_x != _player_x || prev_mouse_path_player_y != _player_y) || prev_mouse_on_unit != _mouse_on_unit))
            {
                _path_update = true;
                prev_mouse_path_x = _x;
                prev_mouse_path_y = _y;
                prev_mouse_path_player_x = _player_x;
                prev_mouse_path_player_y = _player_y;
            }
            
            if (_path_update)
            {
                var _newgrid = o_controller.newgrid;
                var _collision_swap = false;
                var _mouse_x_grid = mouse_x div 26;
                var _mouse_y_grid = mouse_y div 26;
                
                with (o_floor_target)
                {
                    if (is_in_fog && is_on_unit)
                    {
                        if (astar_get_cell(_newgrid, _mouse_x_grid, _mouse_y_grid) == -1)
                        {
                            _collision_swap = true;
                            astar_clear_cell(_newgrid, _mouse_x_grid, _mouse_y_grid);
                        }
                    }
                }
                
                prev_mouse_path_possible = scr_grid_path_player(_newgrid, drawpath2, xx, yy, mouse_x, mouse_y, 1);
                
                if (prev_mouse_path_possible && _mouse_on_unit)
                    prev_mouse_path_possible = false;
                
                if (_collision_swap)
                    astar_add_cell(_newgrid, _mouse_x_grid, _mouse_y_grid, 1000000, false);
            }
            
            if (!_mouseInFog && prev_mouse_path_possible && path_position == path_positionprevious && _NPC_validate)
            {
                if (o_floor_target.invis && !global.consoleEnabled)
                    scr_player_path_draw(drawpath2, dsize, waypoint_alpha, 1, 1, 0, false);
            }
        }
        else if (_NPC_validate && !global.consoleEnabled)
        {
            scr_player_path_draw(path, dsize, waypoint_alpha, step + 1, 0, 0, false);
        }
    }
    
    prev_mouse_on_unit = _mouse_on_unit;
}

with (o_player)
{
    if (!global.UI_is_on || global.consoleEnabled || _cutscene || _cameraDrag || global.skill_select || global.skill_activate || instance_exists(o_screenshotSaver) || position_meeting(global.guiMouseX, global.guiMouseY, c_GUI))
        break;
    
    way_diss /= 1.3;
    scr_selfcell_swap(0);
    var _player_id = id;
    
    with (o_floor_target)
    {
        var _meditation = false;
        
        with (o_Meditative_Attitude)
        {
            if (is_activate)
                _meditation = true;
        }
        
        if (!astar_grid_path(o_controller.newgrid, other.Drawpath, scr_round_cell(_player_id.x), scr_round_cell(_player_id.y), scr_round_cell(mouse_x), scr_round_cell(mouse_y), true) || _mouse_on_unit)
        {
            if (other.speed == 0 && !(is_on_unit && is_in_fog))
                image_index = 1;
        }
        
        if (_mouseInFog)
            image_index = 0;
        
        image_yscale = image_xscale;
        
        if (invis && cursor == 2136 && !invisible && _allow && !_meditation && point_in_rectangle(draw_x, draw_y, 0, 0, room_width, room_height))
        {
            if (!en)
                draw_sprite_ext(sprite_index, image_index, draw_x, draw_y, image_xscale, image_yscale, image_angle, image_blend, 1 - (other.way_diss / 2));
        }
    }
    
    scr_selfcell_swap(1);
}
