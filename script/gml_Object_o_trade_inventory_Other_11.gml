var _tradeID = id;
var _tradeItemsContainerHidden = itemsContainerHidden;
var _tradeCellsContainer = cellsContainer;
var _tradeLootList = loot_list;
var _tradeLootListSize = 0;
var _tradeCategory = category;
__dsDebuggerListClear(_tradeLootList);
__show_debug_message("Before sort:");

with (o_inv_slot)
{
    if (owner == _tradeID)
    {
        image_alpha = 1;
        scr_guiVisibleUpdate(id, false);
        scr_guiContainerChildAdd(_tradeItemsContainerHidden, id);
        __show_debug_message(string(ds_list_size(_tradeLootList)) + ": " + object_get_name(object_index));
        ds_list_add(_tradeLootList, id);
    }
}

_tradeLootListSize = ds_list_size(_tradeLootList);
scr_trade_inventory_sort(_tradeLootList);
__show_debug_message("After sort:");

for (var _i = 0; _i < _tradeLootListSize; _i++)
{
    with (ds_list_find_value(_tradeLootList, _i))
        __show_debug_message(string(_i) + ": " + object_get_name(object_index));
}

scr_inventory_container_cells_clear(id, _tradeCellsContainer);
scr_inventory_container_cells_add(id, _tradeCellsContainer, cellsRowHeight, true);

for (var _i = 0; _i < _tradeLootListSize; _i++)
{
    with (ds_list_find_value(_tradeLootList, _i))
    {
        if (object_index == o_inv_moneybag_trade || object_index == o_inv_gold)
        {
            if (_tradeCategory == "all" || ds_list_find_index(trade_category_list, _tradeCategory) != -1)
            {
                if (!scr_inventory_add(_tradeID))
                {
                    scr_inventory_container_cells_add(_tradeID, _tradeCellsContainer, 5, true);
                    scr_inventory_add(_tradeID);
                }
            }
        }
    }
}

for (var _i = 0; _i < _tradeLootListSize; _i++)
{
    with (ds_list_find_value(_tradeLootList, _i))
    {
        if (object_index != o_inv_gold)
        {
            if (_tradeCategory == "all" || ds_list_find_index(trade_category_list, _tradeCategory) != -1)
            {
                if (!scr_inventory_add(_tradeID))
                {
                    scr_inventory_container_cells_add(_tradeID, _tradeCellsContainer, 5, true);
                    scr_inventory_add(_tradeID);
                }
            }
        }
    }
}

event_user(2);
