function scr_add_answer_to_dialog()
{
    var _answer_array = [];
    var _count = argument_count;
    var _key_array = argument[0];
    var _is_array = false;
    
    if (is_array(_key_array))
    {
        _count = array_length(_key_array);
        _is_array = true;
    }
    
    for (var i = 0; i < _count; i++)
    {
        var _answer_key;
        
        if (!_is_array)
            _answer_key = argument[i];
        else
            _answer_key = _key_array[i];
        
        var _answer = ds_map_find_value(owner.questions_map, _answer_key);
        var _is_block = ds_map_find_value(owner.questions_close_map, _answer_key);
        
        if (!__is_undefined(_is_block))
        {
            if (_is_block != 0)
                _answer = "";
        }
        
        if (__is_undefined(_answer))
        {
            _answer = ds_map_find_value(global.npc_lines_map, _answer_key);
            
            if (_answer_key == "paidRumor_pay")
                _answer = scr_replace_contract_text(_answer, 25, "%price%");
        }
        
        if (__is_undefined(_answer))
            _answer = _answer_key;
        
        array_push(_answer_array, _answer);
    }
    
    return _answer_array;
}
