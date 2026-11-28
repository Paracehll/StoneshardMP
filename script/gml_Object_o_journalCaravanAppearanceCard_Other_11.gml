event_inherited();
isPlaceholder = appearanceKey == "N/A";

if (partKey == "flag")
{
    frameSpriteIndex = isPlaceholder ? 15936 : 9358;
    frameSpriteIndexActive = 14726;
}
else
{
    frameSpriteIndex = isPlaceholder ? 4470 : 5090;
    frameSpriteIndexActive = 16641;
}

if (!isPlaceholder)
{
    if (partKey != "flag" && appearanceKey == "blank")
    {
        name = ds_map_find_value_ext(global.caravan_appearance_text, "blank", "N/A");
        attributes_data_updated = true;
        hoverHas = false;
    }
    else
    {
        attributes_data_updated = false;
        hoverHas = true;
    }
    
    if (!attributes_data_updated)
    {
        scr_consum_get_value_for_hover(idName);
        attributes_data_updated = true;
    }
}

frameSpriteWidth = sprite_get_width(frameSpriteIndex);
frameSpriteHeight = sprite_get_height(frameSpriteIndex);
image_xscale = frameSpriteWidth;
image_yscale = nameMaxHeight + frameSpriteHeight;
scr_guiSizeUpdate(id, image_xscale, image_yscale);

if (!isPlaceholder)
{
    scr_guiInteractiveStateUpdate(id, 0, 1, 2, 4);
    scr_guiInteractiveEventUpdate(id, 15);
}
