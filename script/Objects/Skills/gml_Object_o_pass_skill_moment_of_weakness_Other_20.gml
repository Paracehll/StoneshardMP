event_inherited();

if (is_open)
{
    if (scr_is_weapon_type_any_hand("mace"))
    {
        with (target)
        {
            if (scr_instance_exists_in_list(5918) || scr_instance_exists_in_list(5917) || scr_instance_exists_in_list(5920))
            {
                with (o_player)
                {
                    Bodypart_Damage += 25;
                    CRT += 5;
                }
            }
            
            var _wounds = scr_instance_in_list(5965, buffs, 1);
            var _stage = 0;
            
            if (_wounds != -4)
            {
                var _size = array_length(_wounds);
                
                for (var i = 0; i < _size; i++)
                {
                    var _inj = _wounds[i];
                    _stage += _inj.form;
                }
            }
            
            with (o_player)
            {
                Daze_Chance += (5 * _stage);
                Stagger_Chance += (10 * _stage);
            }
        }
    }
}
