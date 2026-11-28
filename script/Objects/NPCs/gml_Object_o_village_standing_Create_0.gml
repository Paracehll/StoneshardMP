event_inherited();
rumors = false;
chat = true;
scr_npc_gold_init(3, 6);
spawn_x = xx;
swap_target = false;
alarm_speech_count = -1;
alarm_speech_count_repeat = -1;
start = -4;
work = -4;
state = "idle";
idle_spr = sprite_index;
move_target = -4;
sleep_indicator = -4;
voice_tag = "";
voice_tag_respect = voice_tag;
voice_tag_amity = voice_tag;
voice_tag_admiration = voice_tag;
id_name = object_get_name(object_index);
voice_tag_neutral = voice_tag;
voice_tag_dislike = voice_tag;
voice_tag_hatred = voice_tag;
retreat_voice_tag = "npc_crimeAlarm";
voice_tag_crimeAlarm = "npc_crimeAlarm";
voice_tag_crimeTheft = "npc_crimeTheft";
voice_tag_crimeBrawl = "npc_crimeBrawl";
voice_tag_crimeGeneric = "npc_crimeGeneric";
voice_tag_crimeKill = "npc_crimeKill";
is_single_animation = false;
ignore_crime = false;

do_peasant_work = function()
{
    if (state != "jailed")
    {
        if (is_fixed)
        {
            if (instance_exists(move_target) && is_life)
                scr_npc_animation_sound(move_target.work_sound_list);
            
            scr_npc_change_animation(fixed_sprite);
        }
        else if (array_length(working_array) != 0)
        {
            var _distance = scr_tile_distance(id, target);
            var _work_target = working_array[point];
            
            if (_distance == 0 && is_life && animate)
            {
                var _spr = __asset_get_index(sprite_get_name(idle_spr) + "_work");
                
                if (!_spr)
                {
                    if (instance_exists(move_target))
                    {
                        if (move_target.npc_sprite != -4)
                        {
                            _spr = move_target.npc_sprite;
                            
                            if (is_array(_spr))
                                _spr = _spr[irandom(array_length(_spr) - 1)];
                        }
                    }
                    
                    if (instance_exists(_work_target) && _work_target.npc_sprite != -4)
                    {
                        _spr = _work_target.npc_sprite;
                        
                        if (is_array(_spr))
                            _spr = _spr[irandom(array_length(_spr) - 1)];
                    }
                }
                
                if (!_spr)
                    _spr = choose(__asset_get_index(sprite_get_name(idle_spr) + "_idle01"), __asset_get_index(sprite_get_name(idle_spr) + "_idle02"));
                
                if (_spr)
                {
                    scr_npc_animation_sound(move_target.work_sound_list);
                    scr_npc_change_animation(_spr);
                    image_xscale = choose(-1, 1);
                    
                    if (instance_exists(move_target))
                    {
                        if (move_target.set_image_xscale != 0)
                            image_xscale = move_target.set_image_xscale;
                    }
                    
                    scr_stateTalk(_work_target);
                }
            }
            else if (instance_exists(target))
            {
                if (!animate && _distance == 0)
                    scr_roamer_animation_end();
                
                scr_turn_npc(target.x, target.y);
            }
        }
        else if (is_work)
        {
            var spridle = __asset_get_index(sprite_get_name(idle_spr) + "_idle");
            
            if (sprite_exists(spridle))
                scr_npc_change_animation_idle(spridle, irandom_range(20, 30));
            
            if (is_life)
            {
                if (instance_exists(move_target))
                    scr_npc_animation_sound(move_target.work_sound_list);
                
                scr_npc_change_animation(__asset_get_index(sprite_get_name(idle_spr) + "_work"));
            }
            
            scr_stateTalk(move_target);
        }
        else if (instance_exists(work) && scr_tile_distance_xy(x, y, work.x, work.y) < 13)
        {
            if (scr_chance_value(33))
            {
                if (!instance_exists(target) || target.object_index == o_NPC_target)
                {
                    var side = scr_tile_around_target(id, radius);
                    var _x, _y;
                    
                    if (array_length(side))
                    {
                        _x = x + side[0];
                        _y = y + side[1];
                    }
                    
                    target = instance_nearest(_x, _y, o_NPC);
                }
                
                if (instance_exists(target))
                {
                    if (scr_tile_distance(id, target) > 1)
                        scr_turn_npc(target.x, target.y);
                    else
                        target = move_target;
                }
            }
        }
        else
        {
            target = move_target;
            
            if (instance_exists(work))
                scr_turn_npc(work.x, work.y);
        }
    }
};

do_patrolling = function()
{
    if (animation_CD > 0)
        animation_CD--;
    
    if (animation_CD == 0)
    {
        if (is_life)
        {
            if (has_torch)
            {
                var _spr_name = sprite_get_name(spr_work);
                var _spr = sprite_get_index(_spr_name + "_torch", spr_work);
                scr_npc_change_animation(_spr);
            }
            else
            {
                scr_npc_change_animation(spr_work);
            }
            
            switching = false;
        }
        
        animation_CD = irandom_range(30, 45);
    }
    else
    {
        switching = true;
    }
    
    if (is_life && path_patrol >= 0)
    {
        if (path_step == (path_get_number(path_patrol) - 1))
        {
            path_step = 0;
            path_reverse(path_patrol);
            
            if (!path_get_closed(path_patrol))
                path_reverse(path_patrol);
        }
        
        with (o_controller)
        {
            scr_collision_clear(newgrid, other.xx / 26, other.yy / 26);
            scr_collision_clear(newgrid, other.x / 26, other.y / 26);
        }
        
        if (!scr_is_cutscene())
        {
            if (path_step < (path_get_number(path_patrol) - 1))
            {
                path_step++;
                var _x = path_get_point_x(path_patrol, path_step);
                var _y = path_get_point_y(path_patrol, path_step);
                
                if (astar_get_cell(o_controller.newgrid, _x / 26, _y / 26) == 0)
                    scr_turn_npc(_x + 13, _y + 13);
                else
                    path_step--;
            }
        }
        
        with (o_controller)
            scr_collision_clear(newgrid, other.xx / 26, other.yy / 26);
    }
};

do_sleep = function()
{
    with (o_controller)
        scr_collision_clear(newgrid, other.x / 26, other.y / 26);
    
    var change_object = -4;
    
    if (sleep_target != -4)
        change_object = sleep_target;
    else if (array_length(target_array) > 0)
        change_object = target_array[3];
    
    if (!is_sleeping)
    {
        if (instance_exists(change_object))
            scr_change_coordinat(change_object.start_x + 13, change_object.start_y + 13);
        
        with (scr_instance_exists_in_list(5925))
            instance_destroy();
        
        VSN = bVSN;
        scr_effect_create(5925, -1, id, id, 1, false);
        diff_x = 0;
        diff_y = 0;
        draw_x = x;
        draw_y = y;
        depth_add = -5;
        var sleep_spr = __asset_get_index(sprite_get_name(idle_spr) + "_sleep");
        
        if (!sleep_spr)
            sleep_spr = spr_sleep;
        
        scr_npc_change_animation(sleep_spr, 0);
        is_sleeping = true;
        
        if (!audio_is_playing(work_sound))
        {
            var _sound;
            
            if (sex == "male")
                _sound = choose(173, 2407, 2547);
            else
                _sound = choose(290, 279, 2414);
            
            work_sound = scr_audio_play_at_loop(_sound);
        }
    }
    
    if (instance_exists(change_object))
    {
        if (change_object.depth_add != -4)
            depth_add = change_object.depth_add;
    }
};

do_animation_random_index = function()
{
    if (is_life)
    {
        scr_npc_change_animation(spr_work);
        image_index = irandom(image_number);
        
        if (instance_exists(move_target))
        {
            if (move_target.set_image_xscale != 0)
                image_xscale = move_target.set_image_xscale;
        }
    }
};

do_animation = function(arg0)
{
    var _is_random_index = false;
    var _spr = sprite_index;
    var _can_change = true;
    
    if (instance_exists(move_target))
    {
        if (move_target.is_teleport && object_index != o_npc_tott)
            _can_change = !scr_npc_teleport_to_work(move_target);
        
        if (move_target.npc_sprite != -4)
        {
            _spr = move_target.npc_sprite;
            _is_random_index = move_target.is_random_index;
        }
        else
        {
            _can_change = false;
        }
        
        if (!__is_undefined(arg0))
            _spr = arg0;
        
        if (move_target.instantly)
            _can_change = true;
        
        if (move_target.idle_state != -4)
            idle_state = move_target.idle_state;
    }
    
    if ((_can_change || first_move) && instance_exists(move_target))
    {
        if (move_target.depth_add != -4)
            depth_add = move_target.depth_add;
        
        if (is_life || is_array(_spr) || !__is_undefined(arg0))
        {
            event_user(8);
            
            if (is_array(_spr))
            {
                var _anim = _spr[irandom(array_length(_spr) - 1)];
                
                if (sprite_index != _anim)
                {
                    if (scr_npc_change_animation_idle(_anim))
                    {
                        if (move_target.check_sprite == -1 || sprite_index == move_target.check_sprite)
                            scr_npc_animation_sound(move_target.work_sound_list);
                        
                        alarm_speech_count = move_target.alarm_speech_count;
                        alarm_speech_count_repeat = move_target.alarm_speech_count_repeat;
                        
                        if (move_target.animation_speech_key != "")
                        {
                            animation_speech_key = move_target.animation_speech_key;
                            animation_speech_chance = move_target.animation_speech_chance;
                        }
                        
                        if (alarm_speech_count != -1)
                            alarm[8] = alarm_speech_count;
                        
                        if (move_target.is_random_index)
                            image_index = irandom(image_number);
                        
                        if (move_target.set_image_xscale != 0)
                            image_xscale = move_target.set_image_xscale;
                        
                        if (move_target.set_idle_state != -4)
                            idle_state = move_target.set_idle_state;
                    }
                }
            }
            else
            {
                if (is_life)
                {
                    if (move_target.loop_sound)
                    {
                        var sound = scr_random_snd_list(move_target.work_sound_list);
                        work_sound = scr_audio_play_at_loop(sound, 260);
                    }
                    else if (sprite_index != _spr)
                    {
                        if (move_target.alarm_3_count == -1)
                        {
                            scr_npc_animation_sound(move_target.work_sound_list);
                        }
                        else if (object_index != o_villagechicken2)
                        {
                            with (move_target)
                                alarm[3] = alarm_3_count;
                        }
                    }
                }
                
                scr_npc_change_animation(_spr);
                alarm_speech_count = move_target.alarm_speech_count;
                alarm_speech_count_repeat = move_target.alarm_speech_count_repeat;
                
                if (move_target.animation_speech_key != "")
                    animation_speech_key = move_target.animation_speech_key;
                
                if (alarm_speech_count != -1)
                    alarm[8] = alarm_speech_count;
                
                if (move_target.is_random_index)
                    image_index = irandom(image_number);
                
                if (move_target.set_image_xscale != 0)
                    image_xscale = move_target.set_image_xscale;
                
                if (move_target.set_idle_state != -4)
                    idle_state = move_target.set_idle_state;
            }
        }
        
        if (move_target.npc_script != -4)
            move_target.npc_script();
        
        if (move_target.animation_object != -4 && !instance_exists(animation_object))
            animation_object = scr_npc_create_addition_animation(378);
    }
};

do_animation_willow_knife = function()
{
    var _state_check = 0;
    
    with (o_npc_willow_bodyguard)
    {
        if (state == "work")
            _state_check++;
    }
    
    if (_state_check == 3)
    {
        with (o_npc_willow_bodyguard)
        {
            if (animation_turn)
            {
                var _spr = work_spr;
                do_animation(_spr);
                
                if (!audio_is_playing(work_sound))
                    work_sound = scr_audio_play_at(sound_animation, 182);
            }
            else
            {
                image_index = 0;
                var _spr = __asset_get_index(sprite_get_name(default_sprite) + "_fillet_stop");
                do_animation(_spr);
            }
        }
        
        if (o_npc_willow_bodyguard03.animation_turn)
        {
            with (o_npc_willow_bodyguard01)
                do_animation(13791);
        }
    }
    else if (instance_exists(move_target))
    {
        do_animation(move_target.npc_sprite);
    }
};

do_carpenter_work = function()
{
    if (work_KD > 0)
    {
        if (image_speed > 0)
            work_KD--;
    }
    else
    {
        work_KD = irandom_range(20, 30);
        swap_target = true;
    }
    
    if (!target)
        target = temp_work;
    
    if (scr_tile_distance(id, target) > 0)
    {
        scr_npc_change_sprite_idle();
        
        if (instance_exists(target))
            scr_turn_npc(target.x, target.y);
    }
    else
    {
        if (is_life)
            scr_npc_animation_sound(work_sound_1);
        
        if (target == temp_work && draw_x == x && draw_y == y)
        {
            scr_npc_change_animation(work_spr);
            
            if (instance_exists(target))
            {
                if (target.depth_add != -4)
                    depth_add = target.depth_add;
            }
        }
        else if (target == work && draw_x == x && draw_y == y)
        {
            if (instance_exists(target))
            {
                if (target.depth_add != -4)
                    depth_add = target.depth_add;
            }
            
            if (is_life)
                scr_npc_animation_sound(work_sound_2);
            
            scr_npc_change_animation(work_spr2);
        }
    }
};

choose_right_floor = function(arg0, arg1)
{
    var _return_floor = arg0;
    var _path = __dsDebuggerListCreate();
    ds_list_add(_path, "H3", "H2", "H1", "S1", "T1", "T2", "T3");
    var _current_position = ds_list_find_index(_path, arg0);
    
    if (ds_list_find_index(_path, arg1) == -1 || _current_position == -1)
    {
        __dsDebuggerListClear(_path);
        ds_list_add(_path, "C1", "S1", "H1");
        _current_position = ds_list_find_index(_path, arg0);
    }
    
    if (_current_position == -1)
    {
        __dsDebuggerListClear(_path);
        ds_list_add(_path, "C1", "S1", "T1");
        _current_position = ds_list_find_index(_path, arg0);
    }
    
    if (_current_position == -1)
    {
        _path = __dsDebuggerListDestroy(_path);
        return _return_floor;
    }
    else
    {
        var _next_position = ds_list_find_index(_path, arg1);
        
        if (_next_position == -1)
            _return_floor = ds_list_find_value(_path, _current_position + 1);
        else if (_current_position == -1 || _next_position > _current_position)
            _return_floor = ds_list_find_value(_path, _current_position + 1);
        else if (_next_position < _current_position)
            _return_floor = ds_list_find_value(_path, _current_position - 1);
        
        _path = __dsDebuggerListDestroy(_path);
        return _return_floor;
    }
};

change_ko_state = function()
{
    if (global.floor_counter > 0 && scr_instance_exists_in_list(1913))
        return false;
    
    if (!ai_is_on)
        scr_unit_regen(1, 1, false);
    
    if (HP < (max_hp * KO_factor))
    {
        return false;
    }
    else if (!scr_pat_prototype(x, y, 0, 0))
    {
        state = "idle";
        scr_update_FSM_NPC();
        previous_target = -4;
        is_neutral = true;
        return true;
    }
    
    return false;
};

time_period_morning = do_animation;
time_period_day = do_animation;
time_period_evening = do_animation;
time_period_night = do_sleep;
