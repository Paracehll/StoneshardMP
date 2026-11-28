event_inherited();
depth = -12100;
active = false;
alarm[0] = 5;
contentType = 4769;
title = scr_stringTransform(ds_list_find_value_ext(global.inv_text, 1, "N/A"), true);
closeLeftMenu = true;

if (global.resolution == "2560x1440")
{
    var _extraSize = 10;
    
    with (scr_guiCreateSimple(id, 931, depth + 1, 36, -_extraSize))
    {
        sprite_index = s_point;
        image_xscale = 357 + _extraSize;
        image_yscale = 720 + (_extraSize * 2);
    }
}

itemsContainerWidth = 538;
itemsContainerHeight = 268;
itemsContainer = scr_guiCreateContainer(id, 85, depth, adaptiveOffsetX, adaptiveOffsetY + 151);
cellsContainer = scr_inventory_container_create(itemsContainer, 10);
scr_inventory_container_cells_add(id, cellsContainer, 5);
global.extra_slot_open = false;
global.extra_back_slot_id = scr_guiCreateContainer(id, 4782, depth - 1, adaptiveOffsetX - 126, adaptiveOffsetY + 31);
global.extra_bag_visual_id = scr_guiCreateSimple(id, 9675, depth + 1, adaptiveOffsetX - 100, adaptiveOffsetY + 70);
global.extra_toggle_btn_id = scr_guiCreateInteractive(id, 9676, depth - 3, adaptiveOffsetX + 110, adaptiveOffsetY + 2);
global.extra_bag_close_id = scr_guiCreateInteractive(id, 9677, depth - 3, adaptiveOffsetX - 42, adaptiveOffsetY);
scr_guiCreateContainer(id, 4778, depth - 1, adaptiveOffsetX, adaptiveOffsetY);
scr_guiCreateContainer(id, 4780, depth - 1, 216 + adaptiveOffsetX, adaptiveOffsetY);
scr_guiCreateContainer(id, 4784, depth - 1, 54 + adaptiveOffsetX, adaptiveOffsetY);
scr_guiCreateContainer(id, 4782, depth - 1, 108 + adaptiveOffsetX, adaptiveOffsetY);
scr_guiCreateContainer(id, 4785, depth - 1, 135 + adaptiveOffsetX, 81 + adaptiveOffsetY);
scr_guiCreateContainer(id, 4787, depth - 1, 54 + adaptiveOffsetX, 81 + adaptiveOffsetY);
scr_guiCreateContainer(id, 4786, depth - 1, 162 + adaptiveOffsetX, 81 + adaptiveOffsetY);
scr_guiCreateContainer(id, 4789, depth - 1, 162 + adaptiveOffsetX, 54 + adaptiveOffsetY);
scr_guiCreateContainer(id, 4790, depth - 1, 162 + adaptiveOffsetX, adaptiveOffsetY);
scr_guiCreateContainer(id, 4783, depth - 1, 108 + adaptiveOffsetX, 81 + adaptiveOffsetY);
scr_guiCreateContainer(id, 5523, depth - 1, 108 + adaptiveOffsetX, 108 + adaptiveOffsetY);
scr_guiCreateInteractive(id, 4791, depth - 3, 9 + adaptiveOffsetX, 142 + adaptiveOffsetY);
scr_guiCreateInteractive(id, 4793, depth - 3, 37 + adaptiveOffsetX, 142 + adaptiveOffsetY);
scr_adaptiveCloseButtonCreate(id, depth - 3, 318, 3);
is_start_equipment = false;

if (!global.is_load_game)
{
    scr_inventory_add_item(9735);
    
    if (global.bounty_contract_enabled)
        scr_inventory_add_item(asset_get_index("o_inv_bounty_shop_contract"));
}
