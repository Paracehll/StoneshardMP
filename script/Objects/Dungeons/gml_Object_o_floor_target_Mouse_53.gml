target_id = -4;

if (!can_move)
    exit;

if (keyboard_check(vk_shift))
    exit;

if (global.skill_activate)
    exit;

if (scr_is_cutscene())
    exit;

if (global.consoleEnabled)
    exit;

if (position_meeting(global.guiMouseX, global.guiMouseY, c_GUI))
    exit;

if (!global.pickOnlyHighlighted && position_meeting(mouse_x, mouse_y, o_loot))
    exit;

if (position_meeting(mouse_x, mouse_y, o_nameplateLoot))
    exit;

if (position_meeting(mouse_x, mouse_y, o_unit))
    exit;

if (position_meeting(mouse_x, mouse_y, o_carpet_secret))
    exit;

if (instance_exists(o_enemy_path_debug))
    exit;

if (instance_exists(o_open_book))
    exit;

if (scr_rest_disable(5376))
    exit;

if (!is_allow_actions())
    exit;

if (instance_is(i_id, 3804))
    exit;

if (instance_exists(o_player) && !alarm[2])
{
    var _mouseGridX = mouse_x div 26;
    var _mouseGridY = mouse_y div 26;
    var _mouseInFog = scr_isInFog(_mouseGridX, _mouseGridY);
    event_user(2);
    target_id = i_id;
    
    with (o_player)
    {
        context_target_id = -4;
        
        if (path)
        {
            scr_stop_player();
            exit;
        }
    }
    
    image_xscale += 0.1;
    var _preditor = false;
    var _trap = collision_point(mouse_x, mouse_y, o_trap, 0, 0);
    
    with (_trap)
    {
        if (image_alpha > 0.5 && image_speed > 0)
            _preditor = true;
    }
    
    if (!_preditor)
    {
        if (place_meeting(x, y, o_enemy) || place_meeting(x, y, o_abstract_stuff))
            diss = -1;
        
        if (!instance_exists(o_container_parent) && !scr_unitTurnGetTime())
        {
            if (_trap)
                _trap = _trap.image_alpha > 0 && !_trap.is_disarm;
            
            if (target_id == -4 && !_trap)
            {
                if (!scr_mouse_on_unit())
                {
                    if (_mouseInFog)
                    {
                        var _freeCellCoordsArray = scr_mpgridFindNearestFreeCell(o_controller.newgrid, _mouseGridX, _mouseGridY);
                        
                        if (_freeCellCoordsArray[0] != -4 && _freeCellCoordsArray[1] != -4)
                            scr_player_move(_freeCellCoordsArray[0] * 26, _freeCellCoordsArray[1] * 26);
                    }
                    else if (!global.attack_mode_on)
                    {
                        scr_player_move(mouse_x, mouse_y);
                    }
                }
            }
            else if (instance_exists(target_id))
            {
                var dist = scr_can_interract_posgrid(target_id, target_id.in_grid);
                
                if (!dist)
                {
                    var _interract = false;
                    var _place_x = (target_id.grid_x + target_id.placelist[0]) * 26;
                    var _place_y = (target_id.grid_y + target_id.placelist[1]) * 26;
                    
                    if (scr_can_interract_posgrid(target_id, o_player.range) && !scr_isInFog(_place_x, _place_y, false, true))
                    {
                        var _target = -4;
                        
                        with (o_player)
                            _target = scr_projectile_target(_place_x, _place_y, other.target_id);
                        
                        var _is_broken_stuff = object_is_ancestor(target_id.object_index, o_broken_stuff);
                        
                        if (object_is_ancestor(target_id.object_index, o_abstract_stuff) && (_is_broken_stuff || global.attack_mode_on))
                        {
                            if (target_id.can_broke)
                            {
                                with (o_player)
                                {
                                    if (scr_throw(_target, true, other.target_id))
                                        _interract = true;
                                }
                            }
                        }
                    }
                    
                    if (!_interract && path > 0)
                        scr_player_move(path_get_x(path, 1), path_get_y(path, 1));
                }
                else
                {
                    event_user(1);
                }
                
                if (_mouseInFog)
                    target_id = -4;
            }
        }
    }
}
