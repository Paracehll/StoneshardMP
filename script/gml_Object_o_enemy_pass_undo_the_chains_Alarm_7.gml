var _skill = id;
var _name = name;

with (owner)
{
    instance_create_depth(x, y, 0, o_explosion_hole);
    audio_play_sound(snd_spell_ring_of_fire, 1, 0);
    var _array = [1284, 1282, 1283, 1293, 1279, 1292, 1285, 1286];
    var _index = 0;
    
    for (var i = -1; i <= 1; i += 1)
    {
        for (var j = -1; j <= 1; j += 1)
        {
            if (i == 0 && j == 0)
                continue;
            
            var _xx = x + (26 * j);
            var _yy = y + (26 * i);
            
            if (scr_pat_prototype(_xx, _yy) && !scr_tile_get_instance(_xx, _yy))
            {
                _index++;
            }
            else if (scr_water_filter(_xx, _yy, _xx, _yy))
            {
                with (instance_create_depth(x, y, 0, o_undo_the_chains_impact))
                {
                    owner = other.id;
                    name = _name;
                    xx = _xx;
                    yy = _yy;
                    sprite_index = _array[_index];
                    scr_set_lt();
                    _index++;
                    len = point_distance(x, y, owner.x, owner.y);
                    luft = 1;
                }
            }
            else
            {
                _index++;
            }
        }
    }
}
