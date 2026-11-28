if (!instance_exists(o_BlackTablet_ritual_zombie_spawn))
    exit;

var _index = 0;
var _objects = [845, 9607, 2531];
var _priest = instance_find(o_npc_priest_RC, 0);
var _num_objects = array_length(_objects);
var _priest_target_priority_value = 50;
var _is_cutscene = false;
var _zombie_spawn_x = 0;
var _zombie_spawn_y = 0;
var _zombie_spawn_count = 0;

with (o_BlackTablet_ritual_zombie_spawn)
{
    var _gx = scr_round_cell(x);
    var _gy = scr_round_cell(y);
    var _side = instance_exists(_priest) ? sign(_priest.x - x) : 0;
    
    if (_side == 0)
        _side = choose(-1, 1);
    
    if (scr_tile_check_enemy((_gx div 26) + _side, _gy div 26) || astar_get_cell(o_controller.newgrid, _gx + (_side * 26), _gy) != -1)
        _side *= -1;
    
    var _object = _objects[_index++ % _num_objects];
    var _enemy_instance = scr_enemy_create(_gx + (_side * 26), _gy, _object, false);
    
    if (!instance_exists(_enemy_instance))
        continue;
    
    with (_enemy_instance)
    {
        if (is_visible(id))
        {
            if (!scr_is_cutscene())
            {
                scr_stop_player();
                scr_cutscene_start();
                _is_cutscene = true;
            }
            
            _zombie_spawn_x += x;
            _zombie_spawn_y += y;
            _zombie_spawn_count++;
        }
        
        image_xscale = -_side;
        scr_enemy_target_priority_add(_priest, _priest_target_priority_value);
        
        if (sprite_index == s_zombie12)
            scr_enemy_start_animation(8772);
        else if (sprite_index == s_zombie13)
            scr_enemy_start_animation(13450);
        else if (sprite_index == s_zombie14)
            scr_enemy_start_animation(16109);
        
        with (instance_create_depth(x, y, 0, o_instance_animation_delay))
        {
            alarm[0] = irandom_range(5, 60);
            target = other.id;
            
            completion_callback = function()
            {
                scr_audio_play_at(choose(1351, 1006, 1946, 2385));
            };
        }
        
        scr_stateNPCCombatAbs(true);
        target = _priest;
    }
}

print_i("Start cutscene", _is_cutscene);

if (_is_cutscene)
    scr_cutscene_stop(110);

if (instance_exists(o_player))
{
    with (o_npc_undertaker_RC)
    {
        if (is_visible(id) && state != "KO")
        {
            scr_dialogue_start("crossroad_gravedigger_wave_zombies", 
            {
                is_activate: !_is_cutscene
            });
        }
    }
    
    if (_is_cutscene && _zombie_spawn_count > 0)
    {
        with (o_cutscene_controller)
        {
            with (o_player)
            {
                _zombie_spawn_x += (x / 2);
                _zombie_spawn_y += (y / 2);
                _zombie_spawn_count += 0.5;
            }
            
            with (o_npc_priest_RC)
            {
                if (is_visible(id))
                {
                    _zombie_spawn_x += x;
                    _zombie_spawn_y += y;
                    _zombie_spawn_count++;
                }
            }
            
            x = _zombie_spawn_x / _zombie_spawn_count;
            y = _zombie_spawn_y / _zombie_spawn_count;
            scr_camera_set_target(id);
            
            delayedScript = function()
            {
                if (instance_exists(o_dialogue))
                    scr_camera_set_target(o_dialogue.owner);
                else
                    scr_camera_reset();
            };
        }
    }
}
