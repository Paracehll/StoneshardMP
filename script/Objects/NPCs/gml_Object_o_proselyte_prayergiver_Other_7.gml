event_inherited();
var _worship = scr_instance_exists_in_list(972);

if (_worship)
{
    if (scr_instance_exists_in_list(5920) || scr_instance_exists_in_list(5918) || scr_instance_exists_in_list(5917) || scr_instance_exists_in_list(361))
    {
        scr_npc_change_animation(default_sprite, 1, image_xscale);
        audio_stop_sound(idle_sound);
    }
    else if (spr == default_sprite)
    {
        scr_npc_change_animation(sprite_get_index(sprite_get_name(default_sprite) + "_pray"), 1, image_xscale);
    }
    
    if (!audio_is_playing(idle_sound))
        idle_sound = scr_audio_play_at(choose(2240, 586, 485, 402));
}

if (create_unit && Unbreakable)
{
    var _ally = scr_enemy_find_ally_target(true, false);
    var _lenght = array_length(_ally);
    
    for (var i = 0; i < _lenght; i++)
    {
        var _target = _ally[i];
        
        if (scr_enemy_vision_check(_target) && _target.object_index != o_proselyte_prayergiver)
            scr_effect_create(6123, 9, _target, _target);
    }
    
    instance_destroy();
}
