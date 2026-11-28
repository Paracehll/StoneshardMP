with (o_trade_category)
    instance_destroy();

var _tradeID = id;
var _trade_category_current_list = __dsDebuggerListCreate();
ds_list_add(_trade_category_current_list, "all");
ds_list_add(_trade_category_current_list, "other");

with (o_inv_slot)
{
    if (owner == _tradeID)
    {
        var _size = ds_list_size(trade_category_list);
        
        for (var i = 0; i < _size; i++)
        {
            var _category = ds_list_find_value(trade_category_list, i);
            
            if (ds_list_find_index(_trade_category_current_list, _category) == -1)
                ds_list_add(_trade_category_current_list, _category);
        }
    }
}

var _trade_category_order = global.tradeCategoryOrder;
var _trade_category_order_size = ds_list_size(_trade_category_order);
var _target_category = category;

for (var i = 0; i < _trade_category_order_size; i++)
{
    var _category = ds_list_find_value(_trade_category_order, i);
    
    if (ds_list_find_index(_trade_category_current_list, _category) == -1)
        continue;
    
    with (scr_guiCreateInteractive(categoriesContainer, 4796, categoriesContainer.depth))
    {
        owner = _tradeID;
        category = _category;
        scr_trade_category_choose_sprite();
        
        if (category == _target_category)
        {
            enter = true;
            is_activate = false;
            image_index = 3;
        }
    }
}

scr_guiContainerRebuild(categoriesContainer);
scr_guiContainerUpdate(categoriesContainer);
categoriesContainerOffsetY = min(219 - categoriesContainer.guiHeight, 0);
scr_guiLayoutOffsetUpdate(categoriesContainer, categoriesContainerX + categoriesContainerOffsetX, categoriesContainerY + categoriesContainerOffsetY);

with (inventoryCategories)
    event_user(0);

_trade_category_current_list = __dsDebuggerListDestroy(_trade_category_current_list);
