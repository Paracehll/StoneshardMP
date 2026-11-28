if (instance_number(o_contract_button) > 1 && number > 0)
    text = string(number) + scr_actionsLogGetSymbol("dotEnum") + scr_actionsLogGetSpace() + string(name);
else
    text = string(name);

if (!canPress)
    textColor = cant_press_color;

scr_colorTextCreate(colorTextMap, text, textColor, textWidthMax);
textWidth = ds_map_find_value(colorTextMap, "width");
textHeight = ds_map_find_value(colorTextMap, "height");

if (dangerLevel)
{
    var _dangerSizeArray = scr_dungeonDangerGetSize(dangerLevel);
    dangerWidth = _dangerSizeArray[0];
    dangerHeight = _dangerSizeArray[1];
}

image_xscale = textWidthMax + (textSpaceX * 2);
image_yscale = textHeight + (textSpaceY * 2);
scr_guiSizeUpdate(id, image_xscale, image_yscale);
