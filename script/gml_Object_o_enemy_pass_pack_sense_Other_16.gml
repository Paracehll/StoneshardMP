event_inherited();

with (owner)
{
    if (state == "attack" || state == "npc combat")
    {
        var _count = 0;
        var _id = id;
        var _VSN = VSN;
        
        with (object_index)
        {
            if (id != _id && scr_tile_distance(id, _id) <= _VSN)
                _count++;
        }
        
        if (_count)
        {
            scr_temp_incr_atr("CRT", 3 * _count, 1, id, id);
            scr_temp_incr_atr("Cooldown_Reduction", -5 * _count, 1, id, id);
            scr_temp_incr_atr("EVS", 5 * _count, 1, id, id);
        }
    }
}
