contract_check_enemy_exists = function()
{
    var _enemy_count = 0;
    
    with (o_enemy)
    {
        if (object_index != o_proselyte_martyr_dead && !is_player(owner))
        {
            _enemy_count++;
            break;
        }
    }
    
    return _enemy_count;
};

contract_map = scr_globaltile_dungeon_get("contract_map");

if (contract_map >= 0)
{
    contract_map = scr_contract_get_map(contract_map);
    
    if (scr_contract_get_info(contract_map, "Category", true) != "clear")
    {
        instance_destroy();
        exit;
    }
    
    floor_is_clear_list = ds_map_find_value(contract_map, "Floor_is_clear_list");
    
    if (contract_check_enemy_exists())
        ds_list_set(floor_is_clear_list, global.floor_counter - 1, 0);
}
else
{
    instance_destroy();
    exit;
}
