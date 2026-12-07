event_inherited();

if (scr_quest_get_progress("GatheringCaravan", "GatheringCaravan_Contracts") != 1)
{
    var _find_contract_faction = "o_Bandit";
    var _size = ds_list_size(contract_list);
    
    for (var i = 0; i < _size; i++)
    {
        var _contract_faction = scr_contract_get_info(ds_list_find_value(contract_list, i), "Faction");
        
        if (_contract_faction == _find_contract_faction)
        {
            var _contract = ds_list_find_value(contract_list, i);
            ds_list_delete(contract_list, i);
            ds_list_insert(contract_list, 0, _contract);
            break;
        }
    }
}
