function scr_bounty_revamp_commission_journal_button()
{
    if (!guiVisible || !quest || !is_numeric(map) || !ds_exists(map, ds_type_map) || ds_map_find_value_ext(map, "Name", "") != "bounty_revamp_commission")
        exit;
    
    if (instance_exists(mapButton))
        instance_destroy(mapButton);
    
    mapButton = -4;
    mapButtonHeight = 0;
    var _state = ds_map_find_value_ext(global.characterDataMap, "bounty_revamp_journal_state", 0);
    
    if ((_state == 1 || _state == 2) && instance_exists(journal))
    {
        var _button_object = asset_get_index("o_bounty_revamp_journal_abandon");
        
        if (_button_object != -1)
        {
            var _x = drawAreaWidth + journal.rightContainerX;
            var _y = drawAreaHeight + journal.rightContainerY;
            bountyAbandonButton = scr_guiCreateInteractive(journal, _button_object, depth - 1);
            
            if (instance_exists(bountyAbandonButton))
            {
                var _button = bountyAbandonButton;
                
                with (_button)
                    scr_guiLayoutOffsetUpdate(id, _x - (sprite_width / 2) - other.contentSpaceX, _y - (sprite_height / 2) - other.contentSpaceY);
                
                mapButtonHeight = (contentSpaceY + _button.sprite_height) * surfaceScale;
            }
        }
    }
    
    contentHeight = titleHeight + infoHeight + lineHeight + descriptionHeight + targetsHeight + rewardsHeight + mapButtonHeight;
}
