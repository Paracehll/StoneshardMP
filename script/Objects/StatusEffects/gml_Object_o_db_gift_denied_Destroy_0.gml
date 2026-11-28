event_inherited();
effect_id = scr_onUnitEffectDestroy(effect_id);

if (duration <= 0)
{
    with (target)
    {
        scr_simple_damage(id, HP);
        
        with (o_enemy_pass_flesh_explosion)
        {
            if (owner == other.id && save_counter == 3)
                save_counter = 2;
        }
        
        with (scr_guiAnimation(14328))
            scr_audio_play_at(920);
    }
    
    with (owner)
    {
        if (id != other.target)
        {
            scr_restore_hp(id, 0.33 * max_hp);
            scr_restore_mp(id, 0.33 * max_mp);
            scr_guiAnimation(13986);
            scr_audio_play_at(2195);
            var _length = array_length(skill_id_name);
            
            for (var i = 0; i < _length; i++)
            {
                var _skill = skill_id_name[i];
                scr_set_kd(_skill, "KD", 0);
            }
        }
    }
}

with (target)
{
    if (is_full_destroy && HP < 1)
    {
        with (instance_create_depth(x - 13, y - 13, 0, o_blood_puddle))
            owner = other.id;
        
        repeat (2)
        {
            var _array = scr_free_tile_array(x, y, 1);
            
            if (is_array(_array) && array_length(_array) > 0)
            {
                var _xx = (x + _array[0]) - 13;
                var _yy = (y + _array[1]) - 13;
                
                with (instance_create_depth(_xx, _yy, 0, o_blood_puddle))
                    owner = other.id;
            }
        }
    }
}
