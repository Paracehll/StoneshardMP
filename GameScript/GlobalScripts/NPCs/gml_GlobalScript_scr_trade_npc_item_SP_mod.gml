function scr_trade_npc_item_SP_mod()
{
    __dsDebuggerListClear(item_sp_mod_list);
    
    for (var i = 0; i < argument_count; i += 2)
    {
        var _item = argument[i];
        var _sp_mod = argument[i + 1];
        ds_list_add(item_sp_mod_list, _item, _sp_mod);
    }
}
