var _layoutOffsetLeft = 0;
var _layoutOffsetTop = 0;

with (o_inventory)
{
    image_index = 0;
    closeLeftMenu = false;
    event_user(2);
    closeLeftMenu = true;
}

with (scr_guiCreateContainer(global.guiBaseContainerSideRight, 1970))
{
    event_user(0);
    scr_gold_count();
    _layoutOffsetLeft += ((guiLayoutOffsetLeft + adaptiveOffsetX) - 30);
    _layoutOffsetTop += (guiLayoutOffsetTop + adaptiveOffsetY + 69);
}

with (o_trade_inventory)
    _layoutOffsetTop += categoriesContainerOffsetY;

if (global.resolution == "1280x720" || global.resolution == "1280x800")
    _layoutOffsetLeft += 12;

scr_guiLayoutOffsetUpdate(id, _layoutOffsetLeft, _layoutOffsetTop);
