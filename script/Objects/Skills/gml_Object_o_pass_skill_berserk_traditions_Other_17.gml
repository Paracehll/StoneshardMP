__dsDebuggerMapClear(data);

if (is_open && instance_exists(owner) && (is_enemy_skill || scr_two_hands_check()))
{
    __dsDebuggerMapClear(data);
    var _hp_lost, _wound_degree, _enemy_count, _pain_count;
    
    with (owner)
    {
        _hp_lost = 0.25 * scr_percent_hp(0.01);
        _pain_count = 0.5 * scr_atr("Pain");
        _wound_degree = 0;
        
        with (o_wound_debuff)
        {
            if (instance_exists(target) && target.id == other.id)
                _wound_degree += form;
        }
        
        _wound_degree *= 10;
        _enemy_count = 8;
        
        if (other.is_enemy_skill)
            _enemy_count *= scr_enemy_count_around(1);
        else
            _enemy_count *= scr_enemy_count_player(1);
    }
    
    ds_map_add(data, "Damage_Received", -_hp_lost);
    ds_map_add(data, "EVS", _wound_degree);
    ds_map_add(data, "CRTD", _enemy_count);
    ds_map_add(data, "Weapon_Damage", _pain_count);
}

event_inherited();
