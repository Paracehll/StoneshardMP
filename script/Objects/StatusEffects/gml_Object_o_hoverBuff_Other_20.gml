event_inherited();

with (owner)
{
    event_user(15);
    gml_Script_scr_he_hover_text();
    other.title = name;
    other.duration = (draw_duration && duration > 0) ? duration : -1;
    other.type = type;
    other.typeColor = type_col;
    other.middleText = (mid_text == "None") ? "N/A" : scr_parse_atr_text(text_map, mid_text);
    other.descriptionText = (desc == "None") ? "N/A" : desc;
    other.attributesArray = scr_hoversGetAttributes(gml_Script_scr_he_hover_data(), global.attribute_order_all);
}

var _linesHeight = 0;

if (duration > 0)
{
    durationText = scr_actionsLogGetSymbol("openRoundBracket") + string(duration) + scr_actionsLogGetSymbol("closeRoundBracket");
    durationTextWidth = scr_stringGetWidth(durationText, global.f_digits, textScale);
    durationTextHeight = scr_stringGetHeight(durationText, global.f_digits, textScale);
}
else
{
    durationTextWidth = 0;
    durationTextHeight = 0;
}

var _titleWidthMax = minWidth - ((durationTextWidth + (5 * surfaceScale)) * (duration > 0));
titleWidth = scr_stringGetWidthExt(title, _titleWidthMax, global.f_digits, textScale);
titleHeight = scr_stringGetHeightExt(title, _titleWidthMax, global.f_digits, textScale);
typeHeight = fontDmgHeight;
_linesHeight += lineHeight;
attributesHeight = 0;
attributesArrayLength = array_length(attributesArray);

if (attributesArrayLength > 0)
{
    for (var _i = 0; _i < attributesArrayLength; _i++)
        attributesHeight += ((array_length(attributesArray[_i]) / 2) * fontDmgHeight);
}

if (middleText == "N/A")
{
    __dsDebuggerMapClear(middleTextMap);
    middleTextHeight = 0;
}
else
{
    scr_colorTextCreate(middleTextMap, middleText, 16777215, minWidth, textScale);
    middleTextHeight = ds_map_find_value(middleTextMap, "height");
    
    if (attributesHeight)
        attributesHeight += spaceHeight;
}

if (descriptionText == "N/A")
{
    descriptionTextHeight = 0;
}
else
{
    descriptionText = scr_stringInsertLineBreaks(descriptionText, minWidth, global.f_dmg, textScale);
    descriptionTextHeight = scr_stringGetHeightExt(descriptionText, minWidth, global.f_dmg, textScale);
    
    if (attributesHeight || middleTextHeight)
        _linesHeight += lineHeight;
}

contentWidth = minWidth;
contentHeight = titleHeight + typeHeight + attributesHeight + middleTextHeight + descriptionTextHeight + _linesHeight;
