text = scr_loot_name(owner);
textColor = scr_loot_color(owner);

if (owner.can_stack)
{
    var _space = scr_actionsLogGetSpace();
    var _openRoundBracket = scr_actionsLogGetSymbol("openRoundBracket");
    var _closeRoundBracket = scr_actionsLogGetSymbol("closeRoundBracket");
    text += (_space + _openRoundBracket + string(owner.stack) + _closeRoundBracket);
}
else if (owner.object_index == o_loot_moneybag || owner.object_index == o_loot_moneybagbank)
{
    var _stack = ds_map_find_value(owner.data, "Stack");
    var _space = scr_actionsLogGetSpace();
    var _openRoundBracket = scr_actionsLogGetSymbol("openRoundBracket");
    var _closeRoundBracket = scr_actionsLogGetSymbol("closeRoundBracket");
    
    if (_stack > 0)
        text += (_space + _openRoundBracket + string(_stack) + _closeRoundBracket);
}
else if (object_is_ancestor(owner.object_index, o_loot_quiver_parent))
{
    var _loot_list = ds_map_find_value(owner.data, "lootList");
    var _size = ds_list_size(_loot_list);
    var _stack = 0;
    
    if (_size > 0)
    {
        for (var i = 0; i < _size; i++)
        {
            var _item = ds_list_find_value(_loot_list, i);
            _stack += ds_list_find_value(_item, 6);
        }
    }
    
    var _space = scr_actionsLogGetSpace();
    var _openRoundBracket = scr_actionsLogGetSymbol("openRoundBracket");
    var _closeRoundBracket = scr_actionsLogGetSymbol("closeRoundBracket");
    
    if (_stack > 0)
        text += (_space + _openRoundBracket + string(_stack) + _closeRoundBracket);
}
