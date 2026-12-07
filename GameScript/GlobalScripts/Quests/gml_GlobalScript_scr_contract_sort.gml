function scr_contract_sort()
{
    var _size = ds_list_size(argument[0]);
    var _list = argument[0];
    var _key = "id";
    var _ascending = true;
    
    if (argument_count > 1)
        _key = argument[1];
    
    if (argument_count > 2)
        _ascending = argument[2];
    
    repeat (_size)
    {
        for (var i = 0; i < (_size - 1); i++)
        {
            var _current_value = scr_contract_get(ds_list_find_value(_list, i), _key);
            var _next_value = scr_contract_get(ds_list_find_value(_list, i + 1), _key);
            
            if (_ascending)
            {
                if (_current_value > _next_value)
                {
                    var _temp = ds_list_find_value(_list, i);
                    ds_list_set(_list, i, ds_list_find_value(_list, i + 1));
                    ds_list_set(_list, i + 1, _temp);
                }
            }
            else if (_current_value < _next_value)
            {
                var _temp = ds_list_find_value(_list, i);
                ds_list_set(_list, i, ds_list_find_value(_list, i + 1));
                ds_list_set(_list, i + 1, _temp);
            }
        }
    }
}
