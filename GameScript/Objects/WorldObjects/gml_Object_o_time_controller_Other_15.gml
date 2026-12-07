var _size = ds_list_size(contract_list);

for (var i = 0; i < _size; i++)
{
    var _contract_map = ds_list_find_value(contract_list, i);
    
    if (ds_map_find_value(_contract_map, "isComplete") && ds_map_find_value(_contract_map, "isTaken"))
    {
        var _locationName = ds_map_find_value(_contract_map, "Contract_Village");
        scr_contract_set_target(_contract_map, "Reward", scr_contract_get_village_coords(_locationName), 5);
    }
}

with (o_npc_caravan_event_controller)
    event_user(0);
