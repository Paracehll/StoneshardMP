var _menusActive = (characterMenuActive || tradeMenuActive || cookingMenuActive || stashLeftMenuActive) && (inventoryMenuActive || skillMenuActive || stashRightMenuActive);

if ((!global.resolutionHigh && _menusActive) || !guiChildrenCount || (escMenuActive || exploreMenuActive || mapActive || bookActive || journalActive))
{
    active = false;
}
else
{
    active = true;
    var _menusLeftWidth = 0;
    var _menusRightWidth = 0;
    
    if (characterMenuActive)
    {
        with (o_character_panel)
            _menusLeftWidth = max(_menusLeftWidth, sprite_width);
    }
    
    if (tradeMenuActive)
    {
        with (o_trade_inventory)
            _menusLeftWidth = max(_menusLeftWidth, sprite_width);
    }
    
    if (cookingMenuActive)
    {
        with (o_craftingMenu)
            _menusLeftWidth = max(_menusLeftWidth, sprite_width);
    }
    
    if (stashLeftMenuActive)
    {
        with (o_stash_inventory_left)
            _menusLeftWidth = max(_menusLeftWidth, sprite_width);
    }
    
    if (inventoryMenuActive)
    {
        with (o_inventory)
            _menusRightWidth = max(_menusRightWidth, sprite_width);
    }
    
    if (skillMenuActive)
    {
        with (o_skillmenu)
            _menusRightWidth = max(_menusRightWidth, sprite_width);
    }
    
    if (stashRightMenuActive)
    {
        with (o_stash_inventory_right)
            _menusRightWidth = max(_menusRightWidth, sprite_width);
    }
    
    var _width = global.cameraWidth - _menusLeftWidth - _menusRightWidth;
    scr_guiContainerSizeMaxUpdate(id, min(buffsWidthMax, _width));
    scr_guiContainerLayoutUpdate(id);
    scr_guiLayoutOffsetUpdate(id, _menusLeftWidth + ((_width - guiWidth) / 2), 10);
    
    with (o_diary)
        scr_guiLayoutOffsetUpdate(id, offsetLeft, max(offsetTop, other.guiLayoutOffsetTop + other.guiHeight + 10));
}

event_user(2);
