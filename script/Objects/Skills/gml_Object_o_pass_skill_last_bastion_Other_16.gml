event_inherited();

if (is_open)
{
    if (is_enemy_skill || scr_is_weapon_type_any_hand("shield"))
    {
        with (owner)
        {
            var _repeat_time = 1;
            var _count = 0;
            
            if (!other.is_enemy_skill)
            {
                _repeat_time += (scr_shield_get_weight() == "Light");
                _count = scr_enemy_count_player(1);
            }
            else
            {
                _count = scr_enemy_count_around(1);
            }
            
            _count = min(_count, 6);
            
            if (_count > 0)
            {
                repeat (_repeat_time)
                {
                    repeat (_count)
                        scr_temp_effect_update(other.object_index, id, "Block_Recovery", 3, 6, 5);
                }
            }
        }
    }
}
