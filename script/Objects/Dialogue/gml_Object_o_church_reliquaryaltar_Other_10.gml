if (!is_execute)
{
    var _contact_id = scr_globaltile_dungeon_get("contract_map");
    
    if (_contact_id >= 0)
    {
        var _contract_map = scr_contract_get_map(_contact_id);
        var _contract_stage = scr_contract_get_target(_contract_map, "o_church_crudealtar", 1);
        
        if (!__is_undefined(_contract_stage))
        {
            if (_contract_stage >= 3)
            {
                image_speed = 1;
                scr_animation_blocker_create();
            }
        }
    }
}
