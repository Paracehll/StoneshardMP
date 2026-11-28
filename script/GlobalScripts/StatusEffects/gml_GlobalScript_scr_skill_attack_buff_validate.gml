function scr_skill_attack_buff_validate(arg0, arg1)
{
    var _result = 0;
    
    with (arg0)
    {
        if (arg1 != -4)
        {
            var _list = scr_get_value_Dmap(arg1, "Category");
            
            if (_list == 0)
                break;
            
            if (ds_list_find_index(_list, "Attack") == -1)
                break;
        }
        
        if (scr_instance_exists_in_list(6084) || scr_instance_exists_in_list(6091))
            _result = 10;
    }
    
    return _result;
}
