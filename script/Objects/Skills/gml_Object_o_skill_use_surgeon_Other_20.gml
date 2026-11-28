event_inherited();

with (o_character_skeleton_progressbar)
{
    var _condition = ds_map_find_value_ext(o_player.Body_Parts_map, keyMap, -4);
    
    if (_condition >= 100)
        disabled = true;
}
