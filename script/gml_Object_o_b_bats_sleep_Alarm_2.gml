event_inherited();
ds_map_add(data, "EVS", -35);

with (target)
{
    depth_add = -100;
    default_sprite = sprite_index;
    scr_npc_change_animation(15440);
    scr_atr_calc(id);
    ai_is_on = false;
    animation_state = "sleep";
    idle_sound = scr_audio_play_at_loop(445);
    Knockback_Immunity = true;
}

if (!is_load)
    stage = max_stage;
