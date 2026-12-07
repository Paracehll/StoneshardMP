event_inherited();

if (owner.Trade_Hovers)
{
    var _modifiersContainer = scr_guiCreateContainer(id, 85, depth, 0, 0, 1);
    var _modifierPrices = scr_guiCreateInteractive(_modifiersContainer, 999, depth - 5);
    var _modifierOffsers = scr_guiCreateInteractive(_modifiersContainer, 999, depth - 5);
    var _modifierWidth = sprite_get_width(s_skillFrame);
    var _modifierHeight = sprite_get_height(s_skillFrame);
    var _modifierOffsetX = floor(sprite_get_width(s_skillFrame) / 2);
    var _modifierOffsetY = floor(sprite_get_height(s_skillFrame) / 2);
    
    with (_modifierPrices)
    {
        npcID = other.owner;
        modifierSpriteIndex = 13187;
        hoverObject = 9060;
        scr_guiLayoutOffsetUpdate(id, _modifierOffsetX, _modifierOffsetY);
        scr_guiSizeUpdate(id, _modifierWidth, _modifierHeight);
    }
    
    with (_modifierOffsers)
    {
        npcID = other.owner;
        modifierSpriteIndex = 14607;
        hoverObject = 631;
        scr_guiLayoutOffsetUpdate(id, _modifierOffsetX, _modifierOffsetY);
        scr_guiSizeUpdate(id, _modifierWidth, _modifierHeight);
    }
    
    if (owner.Stolen_Goods)
    {
        var _modifierFence = scr_guiCreateInteractive(_modifiersContainer, 999, depth - 5);
        
        with (_modifierFence)
        {
            npcID = other.owner;
            modifierSpriteIndex = 12624;
            hoverObject = 6576;
            scr_guiLayoutOffsetUpdate(id, _modifierOffsetX, _modifierOffsetY);
            scr_guiSizeUpdate(id, _modifierWidth, _modifierHeight);
        }
    }
    
    scr_guiContainerChildrenSpaceUpdate(_modifiersContainer, 1);
    scr_guiContainerLayoutUpdate(_modifiersContainer);
    scr_guiLayoutOffsetUpdate(_modifiersContainer, (adaptiveOffsetX - _modifiersContainer.guiWidth) + 281, adaptiveOffsetY + 4);
}

if (owner.can_repair)
{
    repairButton = scr_guiCreateInteractive(id, 4794, depth - 6, adaptiveOffsetX + 65, adaptiveOffsetY + 55);
    
    if (owner.object_index == o_npc_darrel_caravan && scr_caravanFollowerLoyaltyGet("o_npc_darrel_caravan") >= 75)
        upgradeButton = scr_guiCreateInteractive(id, 442, depth - 6, adaptiveOffsetX + 65 + 44, adaptiveOffsetY + 55);
    
    var _hoverText = ds_list_find_value(global.other_hover, 42);
    
    if (owner.Material_Spec[0] == "cloth")
        _hoverText = ds_list_find_value(global.button_hover, 55);
    else if (owner.Material_Spec[0] == "metal")
        _hoverText = ds_list_find_value(global.button_hover, 53);
    else if (owner.Material_Spec[0] == "wood")
        _hoverText = ds_list_find_value(global.button_hover, 54);
    
    with (repairButton)
    {
        npc = other.owner;
        hoverText = _hoverText;
    }
    
    with (upgradeButton)
    {
        npc = other.owner;
        hoverText = ds_list_find_value(global.button_hover, 131);
    }
}

with (mask)
{
    npc = other.owner;
    event_user(15);
}

with (owner)
    is_dialog = true;
