scr_noise_source_produce(18, owner);
var _size = array_length(target_array);

for (var i = 0; i < _size; i++)
{
    with (target_array[i])
    {
        if (state != "attack")
        {
            scr_stateAttackAbs(true);
            scr_audio_play_at(707);
            
            with (scr_guiAnimation(3315, 1, 1, 0))
                scr_set_lt();
        }
    }
}

Psionic_Damage = 9;
damage = 75;
Body_Part_target = "head";
var _target = -4;

with (owner)
{
    with (target)
    {
        if (scr_tile_distance(id, other.id) <= 9)
        {
            if (is_player())
                scr_psy_change("SanitySituational", -3, "for_whom_the_bell_tolls");
            
            scr_temp_incr_atr("Damage_Received", 9, 9, id, id);
            _target = id;
        }
    }
}

if (_target)
    scr_skill_damage(_target);

instance_destroy();
