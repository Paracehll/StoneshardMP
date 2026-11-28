function scr_npc_list_add_dialog(arg0, arg1)
{
    var _lines = scr_npc_dialogue_line_get_raw(arg1, sex, town, occupation, scr_npc_dialogue_name_tag(id), faction_key);
    
    if (is_array(_lines))
    {
        var _line_count = array_length(_lines);
        var i = _line_count - 1;
        
        while (i >= 0)
        {
            ds_list_add(arg0, _lines[i]);
            i--;
        }
    }
}
