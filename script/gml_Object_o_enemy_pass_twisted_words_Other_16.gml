event_inherited();

with (owner)
{
    var _ally_array = scr_enemy_find_ally_target(true, false, VSN, false, true, true);
    var _length = array_length(_ally_array);
    
    for (var i = 0; i < _length; i++)
    {
        with (_ally_array[i])
        {
            scr_temp_incr_atr("Magic_Power", 26, 1, id, id);
            scr_temp_incr_atr("Miscast_Chance", -13, 1, id, id);
        }
    }
}
