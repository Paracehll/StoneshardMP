event_inherited();

with (o_character_skeleton_progressbar)
{
    var _disabled = true;
    
    for (var _i = 1; _i <= 3; _i++)
    {
        if (scr_instance_exists_in_list(__asset_get_index("o_db_inj_" + keyMap + string(_i)), o_player.buffs))
        {
            _disabled = false;
            break;
        }
    }
    
    if (_disabled)
        disabled = true;
}
