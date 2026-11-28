var _pass_skill_size = ds_list_size(pass_skill) - 1;

for (var i = _pass_skill_size; i >= 0; i--)
{
    var _item = ds_list_find_value(pass_skill, i);
    
    if (instance_exists(_item) && (_item.object_index == o_enemy_pass_night_vision || _item.object_index == o_enemy_pass_pyrophobia))
    {
        ds_list_delete(pass_skill, i);
        ds_list_add(pass_skill, _item);
    }
}

var _grid_x = x div 26;
var _grid_y = y div 26;
var _id = id;

with (o_controller)
    ds_grid_set_ext(posgrid, _grid_x, _grid_y, _id);

if (isMiniboss)
{
    if (ds_map_find_value(data, "is_quest_item"))
    {
        var contract = scr_globaltile_dungeon_get("contract_map");
        
        if (contract >= 0)
            contract = scr_contract_get_map(contract);
        
        if (contract)
        {
            var _object_name = object_get_name(object_index);
            var _is_complete = scr_contract_set_target(contract, "Boss", _object_name);
            
            if (!_is_complete)
            {
                var previous_boss = ds_map_find_value(contract, "Boss_ID");
                
                if (previous_boss != -4)
                    scr_contract_set_target(contract, previous_boss, _object_name);
                else
                    scr_contract_set_target(contract, -4, _object_name);
            }
            
            ds_map_replace(contract, "Boss_ID", _object_name);
        }
    }
    
    scr_dungeon_miniboss_update_name();
}

var _size = array_length(skill_id_name);

for (var i = 0; i < _size; i++)
{
    var _skill = skill_id_name[i];
    
    if (scr_passive_skill_is_open(6587, id))
    {
        var _category = scr_get_value_Dmap(_skill, "Category");
        
        if (_category != 0)
        {
            if (ds_list_find_index(_category, "Charge") >= 0)
            {
                var _current_value = scr_get_value_Dmap(_skill, "Range");
                scr_set_kd(_skill, "Range", _current_value + 1);
            }
        }
    }
}
