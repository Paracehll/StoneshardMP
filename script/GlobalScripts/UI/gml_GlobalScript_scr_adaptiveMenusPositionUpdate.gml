function scr_adaptiveMenusPositionUpdate()
{
    switch (object_index)
    {
        case o_inventory:
        case o_skillmenu:
        case o_stash_inventory_right:
            scr_guiLayoutOffsetUpdate(id, global.cameraWidth - (sprite_width * active));
            break;
        
        case o_trade_inventory:
            break;
        
        case o_character_panel:
        case o_stash_inventory_left:
            scr_guiLayoutOffsetUpdate(id, -sprite_width * !active);
            break;
        
        case o_bottompanel:
        case o_dialogue:
            scr_guiLayoutOffsetUpdate(id, (global.cameraWidth - sprite_width) / 2, global.cameraHeight - sprite_height);
            break;
        
        case o_saveMenu:
        case o_journal:
        case o_settings_menu:
        case o_actionsLogFull:
        case o_exploreMenu:
        case o_charSelection:
        case o_skill_confirm_panel:
        case o_exit_confirm_panel:
        case o_split_stack_panel:
        case o_save_error_panel:
        case o_dungeon_error_panel:
        case o_jail_confirm_panel:
        case o_globalmap_cart_confirm_panel:
        case o_settings_menu_confirm:
        case o_skip_time_panel:
            scr_guiLayoutOffsetUpdate(id, (global.cameraWidth - sprite_width) / 2, (global.cameraHeight - sprite_height) / 2);
            break;
        
        case o_container:
        case o_music_menu:
            var _bottomMenuHeight = sprite_get_height(s_bottompanel);
            var _offsetLeft = 0;
            var _offsetTop = global.cameraHeight - _bottomMenuHeight - sprite_height - 10;
            
            if (global.resolutionHigh)
            {
                _offsetLeft = (global.cameraWidth - sprite_width) / 2;
            }
            else
            {
                scr_characterMenuClose(true);
                var _rightMenuWidth = 0;
                
                with (o_inventory)
                    _rightMenuWidth = sprite_get_width(sprite_index);
                
                _offsetLeft = (global.cameraWidth - _rightMenuWidth - sprite_width) / 2;
            }
            
            scr_guiLayoutOffsetUpdate(id, _offsetLeft, _offsetTop);
            break;
        
        case o_container_backpack:
        case o_container_scrollcase:
        case o_container_backpack_hunter:
        case o_container_backpack_alchemist:
        case o_container_backpack_small:
        case o_container_backpack_treasure:
        case o_container_backpack_medical:
        case o_container_backpack_trapper:
        case o_container_backpack_burglar:
        case o_container_beltbag:
        case o_container_gold:
        case o_container_gold_BankPurse:
        case o_container_casket:
        case o_container_small_casket:
        case o_container_church_casket:
        case o_container_quiver:
        case o_container_sling_ammo:
            var _offsetLeft = 0;
            var _offsetTop = 0;
            var _inventoryLeft = scr_inventory_get_left_current();
            var _inventoryRight = scr_inventory_get_right_current();
            instance_destroy(inventory_background_id);
            inventory_background_id = -4;
            
            if (_inventoryLeft == id || _inventoryLeft == -4)
            {
                _offsetLeft = 0;
                _offsetTop = global.cameraHeight - sprite_get_height(s_bottompanel) - sprite_height - 10;
                
                if (global.resolutionHigh)
                {
                    _offsetLeft = (global.cameraWidth - sprite_width) / 2;
                }
                else
                {
                    scr_characterMenuClose(true);
                    var _rightMenuWidth = 0;
                    
                    with (o_inventory)
                        _rightMenuWidth = sprite_get_width(sprite_index);
                    
                    _offsetLeft = (global.cameraWidth - _rightMenuWidth - sprite_width) / 2;
                }
            }
            else
            {
                var _inventoryRightOffsetLeft = 0;
                var _inventoryRightOffsetTop = 0;
                var _inventoryRightWidth = 0;
                var _inventoryRightHeight = 0;
                var _inventoryRightSpriteIndex = 9502;
                var _inventoryRightImageIndex = 0;
                
                with (_inventoryRight)
                {
                    _inventoryRightOffsetLeft = (guiLayoutOffsetLeft + adaptiveOffsetX) - 1;
                    _inventoryRightOffsetTop = (guiLayoutOffsetTop + adaptiveOffsetY) - 1;
                    _inventoryRightWidth = 271;
                    _inventoryRightHeight = 287;
                    _inventoryRightSpriteIndex = sprite_index;
                    _inventoryRightImageIndex = image_index;
                }
                
                depth = -12210;
                _offsetLeft = floor((_inventoryRightOffsetLeft + (_inventoryRightWidth / 2)) - (sprite_width / 2));
                _offsetTop = floor((_inventoryRightOffsetTop + (_inventoryRightHeight / 2)) - (sprite_height / 2));
                inventory_background_id = scr_guiCreateSimple(_inventoryRight, 5563, -12125);
                
                with (inventory_background_id)
                {
                    sprite_index = _inventoryRightSpriteIndex;
                    image_index = _inventoryRightImageIndex;
                }
            }
            
            scr_guiLayoutOffsetUpdate(id, _offsetLeft, _offsetTop);
            break;
    }
}
