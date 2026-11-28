event_inherited();
ds_grid_set(o_controller.posgrid, grid_x, grid_y, id);

with (o_controller)
    scr_collision_clear(newgrid, other.grid_x, other.grid_y);

event_user(8);
turn_done = true;
scr_duration_decrese_simple(0.001, 4786);

if (audio_emitter_exists(sound_emitter))
    audio_emitter_position(sound_emitter, x, y, 0);

if (next_step)
{
    scr_hunger_change(0.01);
    scr_thirsty_change(0.02);
    
    if (ds_exists(snd_step, ds_type_list))
    {
        var leather = 0;
        var light_metal = 0;
        var heavy_metal = 0;
        var cloth = 0;
        
        with (o_inv_weapon_slot)
        {
            if (object_index != o_inv_ring_1 && object_index != o_inv_ring_2 && object_index != o_inv_neck && object_index != o_inv_belt)
            {
                if (instance_exists(children))
                {
                    var mat = ds_map_find_value(children.data, "Material");
                    var a_type = ds_map_find_value(children.data, "Armor_Type");
                    
                    if (mat == "metal" && (a_type == "Light" || a_type == "Medium"))
                        light_metal += 2;
                    else if (mat == "metal" && a_type == "Heavy")
                        heavy_metal += 2.25;
                    else if (mat == "leather" || mat == "wood")
                        leather += 1.25;
                    else if (mat == "cloth")
                        cloth += 1;
                }
            }
        }
        
        var main_snd = scr_random_snd_list(scr_choose_step_sound());
        var add_snd = -4;
        var priority = max(leather, light_metal, heavy_metal, cloth);
        
        if (priority > 0)
        {
            if (cloth > 0)
            {
                add_snd = scr_random_snd_list(cloth_step);
                scr_audio_play_random_volume(add_snd);
            }
            
            if (leather > 0)
            {
                add_snd = scr_random_snd_list(leather_step);
                scr_audio_play_random_volume(add_snd);
            }
            
            if (light_metal > 0)
            {
                add_snd = scr_random_snd_list(light_metal_step);
                scr_audio_play_random_volume(add_snd);
            }
            
            if (heavy_metal > 0)
            {
                add_snd = scr_random_snd_list(metal_step);
                scr_audio_play_random_volume(add_snd);
            }
        }
        
        scr_audio_play_random_pitch(main_snd);
    }
    
    next_step = 0;
}
