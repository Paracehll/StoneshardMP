var _ally_count = 0;

with (owner)
{
    var _target_array = scr_enemy_find_ally_target(true, false, 33);
    _ally_count = min(6, array_length(_target_array));
}

if (instance_exists(owner))
    Unholy_Damage = 9 + (3 * _ally_count);

scr_skill_damage();

with (target)
{
    _ally_count = max(_ally_count, 1);
    scr_temp_incr_atr("Unholy_Resistance", -6 * _ally_count, 9, id, id);
    
    with (scr_guiAnimation(8195, 1, 1, 0))
        scr_set_lt();
    
    scr_audio_play_at(472);
    
    with (scr_instance_exists_in_list(6059))
        instance_destroy();
    
    with (scr_instance_exists_in_list(1857))
        instance_destroy();
    
    with (scr_instance_exists_in_list(2575))
        instance_destroy();
}

instance_destroy();
