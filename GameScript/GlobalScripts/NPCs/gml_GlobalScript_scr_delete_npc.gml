function scr_delete_npc(arg0 = undefined)
{
    if (is_full_destroy && room != r_test)
    {
        if (__is_undefined(arg0))
            arg0 = scr_globaltile_get("room_type");
        
        if (arg0 == "r_OakenBreweryPre" || arg0 == "any")
        {
            var _idNameDeleteList = scr_globaltile_get("idNameDeleteList");
            
            if (_idNameDeleteList == -4)
            {
                _idNameDeleteList = __dsDebuggerListCreate();
                scr_globaltile_set_list("idNameDeleteList", _idNameDeleteList);
            }
            
            scr_npc_destroy_global_data();
            ds_list_add(_idNameDeleteList, id_name);
        }
    }
}
