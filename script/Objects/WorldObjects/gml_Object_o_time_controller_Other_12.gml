var _complete_number = 0;
var _all_number = 0;
var _contract_map = change_contract_map;
var _target_list = ds_map_find_value(_contract_map, "Targets");
var _target_list_size = ds_list_size(_target_list);
var _next_open = false;

for (var i = 0; i < _target_list_size; i++)
{
    var _task = ds_list_find_value(_target_list, i);
    var _size = ds_list_size(_task);
    
    if (i != 0)
    {
        for (var j = 0; j < _size; j += 6)
        {
            if (_next_open)
            {
                if (ds_list_find_value(_task, j + 4) == -1)
                    ds_list_set(_task, j + 4, 0);
            }
            else
            {
                ds_list_set(_task, j + 4, -1);
            }
        }
    }
    
    _next_open = false;
    
    for (var j = 0; j < _size; j += 6)
    {
        _all_number++;
        var _target = ds_list_find_value(_task, j);
        var _complete = ds_list_find_value(_task, j + 4);
        
        if (_complete)
        {
            _complete_number++;
            _next_open++;
        }
    }
    
    _next_open = (_size / 6) == _next_open;
}

var _is_complete = _complete_number == (_all_number - 1);

if (!_is_complete && ds_map_find_value(_contract_map, "contract_id") == "bastion_StolenGoods")
{
    var _penultimate_task_complete = false;
    var _penultimate_index = _target_list_size - 2;
    
    if (_target_list_size >= 2)
    {
        var _penultimate_task = ds_list_find_value(_target_list, _penultimate_index);
        var _penultimate_task_size = ds_list_size(_penultimate_task);
        
        for (var j = 0; j < _penultimate_task_size; j += 6)
        {
            if (ds_list_find_value(_penultimate_task, j + 1) == ds_list_find_value(_penultimate_task, j + 2))
            {
                ds_list_set(_penultimate_task, j + 4, 1);
                _penultimate_task_complete = true;
                break;
            }
        }
    }
    
    if (_penultimate_task_complete)
    {
        for (var i = 0; i < _penultimate_index; i++)
        {
            var _task = ds_list_find_value(_target_list, i);
            var _size = ds_list_size(_task);
            
            for (var j = 0; j < _size; j += 6)
            {
                if (ds_list_find_value(_task, j + 4) != 1)
                {
                    ds_list_set(_task, j + 4, 1);
                    ds_list_set(_task, j + 1, ds_list_find_value(_task, j + 2));
                }
            }
        }
        
        var _last_task = ds_list_find_value(_target_list, _penultimate_index + 1);
        ds_list_set(_last_task, 4, 0);
    }
    
    _is_complete = _penultimate_task_complete;
}

ds_map_replace(_contract_map, "isComplete", _is_complete);

if (_is_complete)
{
    ds_map_replace(_contract_map, "canBeTaken", false);
    var _locationName = ds_map_find_value(_contract_map, "Contract_Village");
    scr_contract_set_target(_contract_map, "Reward", scr_contract_get_village_coords(_locationName), 5);
    var xy = ds_map_find_value(_contract_map, "Dungeon_Coordinate");
    var _x = real(string_extract(xy, "/", 0));
    var _y = real(string_extract(xy, "/", 1));
    
    if (global.playerGridX == _x && global.playerGridY == _y)
        scr_globaltile_dungeon_set("isComplete", _is_complete);
}
