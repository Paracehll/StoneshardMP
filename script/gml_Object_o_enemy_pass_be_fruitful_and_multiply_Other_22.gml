event_inherited();

with (owner)
{
    var _step = 66;
    var _damage = other.damage - _step;
    var _hp_before = other.damage + HP;
    
    if (_damage)
        HP += _damage;
    
    var _hp_after = HP;
    var _spawn_count = floor((max_hp - _hp_after) / _step) - floor((max_hp - _hp_before) / _step);
    
    repeat (min(1, _spawn_count))
    {
        var _tile = scr_tile_around_target(id, 1);
        
        if (array_length(_tile))
        {
            var _xx = x + _tile[0];
            var _yy = y + _tile[1];
            
            with (scr_enemy_summon(_xx, _yy, 2451, 13989, id, 1, false))
                diss = 600;
            
            scr_pat_prototype(_xx, _yy);
        }
        else
        {
            break;
        }
    }
}
