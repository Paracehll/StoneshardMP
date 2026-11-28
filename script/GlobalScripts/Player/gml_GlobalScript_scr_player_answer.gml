function scr_player_answer(arg0)
{
    var _result = undefined;
    
    if (!string_starts_with(arg0, "custom_"))
        arg0 = "custom_" + arg0;
    
    if (0 || global.playerGridX == -4)
        _result = ds_map_find_value(global.dialog_answer, arg0);
    else if (instance_exists(o_dialogue))
        _result = scr_npc_dialogue_line_get(arg0, true);
    
    if (is_string(_result))
        return _result;
    
    return arg0;
}
