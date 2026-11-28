function scr_journalTaskGetName(arg0, arg1 = false)
{
    var _name = "N/A";
    
    if (arg1)
        _name = questText(ds_map_find_value(arg0, "Name"));
    else
        _name = scr_contract_find_text(ds_map_find_value(arg0, "contract_id"), 1);
    
    return _name;
}
