function scr_torch_highlight_init()
{
    highlight_has = false;
    highlight_visible = false;
    highlight_radius = 52;
    highlight_scale_modifier = 1;
    highlight_offset_x = 0;
    highlight_offset_y = 0;
    highlight_alpha_max = 0.65;
    highlight_alpha = highlight_alpha_max;
}

function scr_torch_highlight_draw()
{
    if (!highlight_has || !highlight_visible)
        exit;
    
    var _highlightsCount = 0;
    var _id = id;
    var _x = x;
    var _y = y;
    var _radius = highlight_radius;
    
    with (o_spotlight_fire)
    {
        if (_id != id && point_distance(_x, _y, x, y) < _radius)
            _highlightsCount++;
        
        if (_highlightsCount >= 3)
            break;
    }
    
    var _alpha = max(0.1, highlight_alpha_max - (_highlightsCount * 0.1));
    var _rotation = sign(image_xscale);
    var _size = ((0.45 + (random(5) / 100)) / 2) * _rotation * highlight_scale_modifier;
    __gpu_set_blendmode(1);
    draw_sprite_ext(s_light, 0, x + (highlight_offset_x * _rotation), y + highlight_offset_y, _size, _size, _size * 100, c_white, highlight_alpha);
    __gpu_set_blendmode(0);
    highlight_alpha = scr_approach(highlight_alpha, _alpha, 0.1);
}

function scr_lamp_attach_to_belt(arg0 = true)
{
    if (ds_map_find_value(data, "isAttacked") != arg0)
    {
        scr_player_torch_sprite_update();
        ds_map_set(data, "isAttached", arg0);
    }
}

function scr_lamp_attach_to_belt_get()
{
    var _id = -4;
    
    with (o_inv_lanterns)
    {
        if (ds_map_find_value(data, "isAttached"))
        {
            _id = id;
            break;
        }
    }
    
    return _id;
}

function scr_torch_try_to_equip(arg0)
{
    var _is_equipped = false;
    
    with (arg0)
    {
        if (!equipped && object_is(object_index, 1136))
        {
            var _is_free_slot = false;
            
            with (o_weapon_slot_parent)
            {
                if (!children)
                {
                    _is_free_slot = true;
                }
                else if (children.hands == 2)
                {
                    _is_free_slot = false;
                    break;
                }
            }
            
            if (_is_free_slot)
                event_user(5);
            
            _is_equipped = equipped;
        }
    }
    
    return _is_equipped;
}

function scr_player_torch_count(arg0 = 1136, arg1 = true)
{
    var _count = 0;
    
    with (o_player)
    {
        if (isGround == -1)
            break;
        
        with (arg0)
        {
            if (equipped || ds_map_find_value(data, "isAttached"))
                _count += (!arg1 || ds_map_find_value(data, "is_fire") == true);
        }
    }
    
    return _count;
}

function scr_player_torch_sprite_update()
{
    if (object_is(object_index, 1136))
    {
        if (scr_player_equipped_get(1136, 4780) == id)
            scr_playerSpriteArrayClear(14);
        else if (scr_player_equipped_get(1136, 4778) == id)
            scr_playerSpriteArrayClear(13);
        else if (scr_lamp_attach_to_belt_get() == id)
            scr_playerSpriteArrayClear(5);
    }
}

function scr_torch_loot_light_active_update(arg0)
{
    if (object_is(object_index, 4127))
    {
        var _lights_data_array_length = array_length(lights_data_array);
        
        for (var _i = 0; _i < _lights_data_array_length; _i += 6)
        {
            with (lights_data_array[_i + 1])
                light_is_active = arg0;
        }
    }
}

function scr_torch_set_lit(arg0 = false)
{
    if (arg0)
        scr_torch_on();
    else
        scr_torch_off();
}

function scr_torch_on(arg0 = false, arg1 = true)
{
    if (!(ds_map_find_value(data, "is_fire") == true) || arg0)
    {
        if (duration_change)
        {
            if (ds_map_find_value(data, "Duration") <= 0)
                return 0;
        }
        else if (ds_map_find_value(data, "charge") <= 0)
        {
            return 0;
        }
        
        if (instance_exists(o_player) && o_player.isGround == -1)
            return 0;
        
        ds_map_set(data, "is_fire", true);
        ds_map_set(data, "is_execute", true);
        
        if (!arg0 && !object_is(object_index, 4100))
        {
            if (!audio_is_playing(snd_torch_igninte))
            {
                audio_play_sound(snd_torch_igninte, 3, 0);
                
                if (object_index == o_inv_lantern_axonian)
                    audio_play_sound(snd_lantern_axonian_ignite, 3, 0);
            }
        }
        
        if (object_is(object_index, 1136))
        {
            if (Fire_Damage)
                scr_consum_add_damage("Fire_Damage", Fire_Damage);
            
            use_text = ds_list_find_value(global.context_menu, 72);
            s_index = s_index_torch_lit;
            char_sprite = char_sprite_torch_lit;
            char_sprite_mask = char_sprite_torch_lit_mask;
            
            if (arg1 && !arg0)
                scr_actionsLog("lightOn", [scr_actionsLogGetName(5376), scr_actionsLogGetName(id)]);
            
            if (!audio_is_playing(snd))
            {
                with (o_player)
                {
                    if (audio_emitter_exists(sound_emitter))
                        other.snd = audio_play_sound_on(sound_emitter, snd_torch_in_hand_loop, 1, 3);
                }
            }
            
            scr_player_torch_sprite_update();
        }
        else
        {
            sprite_index = s_index_torch_lit;
            event_user(12);
            
            if (!audio_is_playing(snd))
                snd = scr_audio_play_at_loop(2555);
        }
        
        global.__light_actualize = true;
        
        with (o_player)
            is_light_recalc_from_player_force = true;
    }
}

function scr_torch_off(arg0 = false, arg1 = true)
{
    if (data == -4)
        return false;
    
    if (ds_map_find_value(data, "is_fire") == true)
    {
        ds_map_set(data, "is_fire", false);
        
        if (!arg0)
        {
            if (!audio_is_playing(snd_torch_extinguish))
            {
                audio_play_sound(snd_torch_extinguish, 3, 0);
                
                if (object_index == o_inv_lantern_axonian || object_index == o_loot_lantern_axonian)
                    audio_play_sound(snd_lantern_axonian_extinguish, 3, 0);
            }
        }
        else
        {
            scr_audio_play_at(427);
        }
        
        audio_stop_sound(snd);
        scr_consum_change_damage("Fire_Damage", 0);
        
        if (object_is(object_index, 1136))
        {
            use_text = ds_list_find_value(global.context_menu, 71);
            s_index = s_index_torch;
            char_sprite = char_sprite_torch;
            char_sprite_mask = char_sprite_torch_mask;
            
            if (arg1)
                scr_actionsLog("lightOff", [scr_actionsLogGetName(5376), scr_actionsLogGetName(id)]);
            
            scr_player_torch_sprite_update();
        }
        else
        {
            sprite_index = s_index_torch;
            event_user(13);
        }
        
        global.__light_actualize = true;
        
        with (o_player)
            is_light_recalc_from_player_force = true;
    }
}

function scr_torch_stuff_next_state_prepare(arg0, arg1, arg2 = "N/A", arg3 = false)
{
    with (arg0)
    {
        sprite_index_next = arg1;
        actions_log_next = arg2;
        skip_turn_next = arg3;
    }
}
