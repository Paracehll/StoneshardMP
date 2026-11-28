event_inherited();

if (is_open)
{
    if (is_enemy_skill || scr_is_weapon_type_any_hand("2hStaff"))
    {
        with (owner)
        {
            var _enemy_count = 0;
            
            if (!is_player())
                _enemy_count = scr_enemy_count_around(VSN);
            else
                _enemy_count = scr_enemy_count_player(VSN);
            
            if (_enemy_count)
            {
                scr_temp_effect_update(other.object_index, id, "Weapon_Damage", 8, 10, 5);
                scr_temp_effect_update(other.object_index, id, "CRT", 3, 10, 5);
            }
        }
    }
}
