var _layoutOffsetLeft = 0;
var _layoutOffsetTop = 0;

with (o_stash_inventory_right)
{
    closeLeftMenu = false;
    event_user(2);
    closeLeftMenu = true;
}

with (o_inventory)
{
    image_index = 1;
    closeLeftMenu = false;
    event_user(1);
    closeLeftMenu = true;
    _layoutOffsetLeft += ((guiLayoutOffsetLeft + adaptiveOffsetX) - 37);
    _layoutOffsetTop += (guiLayoutOffsetTop + adaptiveOffsetY + 69);
    scr_gold_count(true, true);
}

with (o_trade_inventory)
    _layoutOffsetTop += categoriesContainerOffsetY;

if (global.resolution == "1280x720" || global.resolution == "1280x800")
    _layoutOffsetLeft += 12;

scr_guiLayoutOffsetUpdate(id, _layoutOffsetLeft, _layoutOffsetTop);
