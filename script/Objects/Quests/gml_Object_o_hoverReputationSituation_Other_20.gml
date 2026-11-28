event_inherited();
var _linesHeight = 0;

with (owner)
{
    other.title = title;
    other.modifiersArray = modifiersArray;
    other.effects = effects;
    other.description = description;
}

title = scr_stringInsertLineBreaks(title, minWidth, global.f_digits, textScale);
titleHeight = scr_stringGetHeightExt(title, minWidth, global.f_digits, textScale);
_linesHeight += lineHeight;
modifiersArrayLength = array_length(modifiersArray);
modifiersHeight = (modifiersArrayLength / 2) * fontDmgHeight;

if (effects == "None")
{
    __dsDebuggerMapClear(effectsTextMap);
    effectsHeight = 0;
}
else
{
    scr_colorTextCreate(effectsTextMap, effects, 16777215, minWidth, textScale, global.f_dmg);
    effectsHeight = ds_map_find_value(effectsTextMap, "height");
    
    if (modifiersHeight > 0)
        modifiersHeight += spaceHeight;
}

scr_colorTextCreate(descriptionTextMap, description, make_colour_rgb(149, 121, 106), minWidth, textScale);
descriptionHeight = ds_map_find_value(descriptionTextMap, "height");

if (effectsHeight > 0 || modifiersHeight > 0)
    _linesHeight += lineHeight;

contentWidth = minWidth;
contentHeight = titleHeight + modifiersHeight + effectsHeight + descriptionHeight + _linesHeight;
