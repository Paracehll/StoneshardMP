if (instance_exists(o_player))
{
    var _contract_map = scr_globaltile_dungeon_get("contract_map");
    _contract_map = scr_contract_get_map(_contract_map);
    
    if (_contract_map >= 0)
    {
        with (o_time_controller)
            scr_contract_delete(_contract_map, true, false, true, false);
    }
    
    instance_destroy();
}
