event_inherited();
depth = -12120;
categoryEvent = 1;
categoryEventPrevious = -1;

with (scr_guiCreateInteractive(id, 2161, depth))
{
    categoryEvent = 1;
    simpleHoverText = ds_list_find_value_ext(global.inv_text, 1, "N/A");
    
    if (global.resolution == "1280x720" || global.resolution == "1280x800")
        sprite_index = s_category_inventorystash_small;
    else
        sprite_index = s_category_inventorystash;
    
    scr_guiSizeUpdate(id, sprite_width, sprite_height);
}

with (scr_guiCreateInteractive(id, 2161, depth))
{
    categoryEvent = 2;
    simpleHoverText = ds_list_find_value_ext(global.inv_text, 64, "N/A");
    
    if (global.resolution == "1280x720" || global.resolution == "1280x800")
        sprite_index = s_category_caravanstash_small;
    else
        sprite_index = s_category_caravanstash;
    
    scr_guiSizeUpdate(id, sprite_width, sprite_height);
}

scr_guiContainerChildrenSpaceUpdate(id, 0, -1);
alarm[0] = 1;
