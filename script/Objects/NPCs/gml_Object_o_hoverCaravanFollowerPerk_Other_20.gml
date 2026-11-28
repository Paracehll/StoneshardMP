event_inherited();
var _linesHeight = 0;

with (owner)
{
    other.key = key;
    other.kd = kd;
    other.title = ds_map_find_value_ext(global.caravan_follower_perk_names, key, "N/A");
    other.modifiersArray = modifiersArray;
    other.effects = ds_map_find_value_ext(global.caravan_follower_perk_effects, key, "N/A");
    other.openText = perkOpenText;
}

title = scr_stringInsertLineBreaks(title, minWidth, global.f_digits, textScale);
titleHeight = scr_stringGetHeightExt(title, minWidth, global.f_digits, textScale);
type = scr_stringInsertLineBreaks(type, minWidth, global.f_dmg, textScale);
typeHeight = 0;
modifiersArrayLength = array_length(modifiersArray);
modifiersHeight = (modifiersArrayLength / 2) * fontDmgHeight;

if (effects == "None")
{
    effectsHeight = 0;
    __dsDebuggerMapClear(effectsTextMap);
}
else
{
    scr_colorTextCreate(effectsTextMap, effects, make_colour_rgb(157, 154, 154), minWidth, textScale);
    effectsHeight = ds_map_find_value(effectsTextMap, "height");
    
    if (modifiersHeight > 0)
        modifiersHeight += spaceHeight;
}

if (openText == "N/A")
{
    __dsDebuggerMapClear(openTextMap);
    openTextHeight = 0;
}
else
{
    scr_colorTextCreate(openTextMap, openText, make_colour_rgb(172, 60, 81), minWidth, textScale);
    openTextHeight = ds_map_find_value(openTextMap, "height");
}

if (modifiersHeight > 0 || effectsHeight > 0)
    _linesHeight += lineHeight;

if (openTextHeight > 0)
    _linesHeight += lineHeight;

contentWidth = minWidth;
contentHeight = titleHeight + typeHeight + modifiersHeight + effectsHeight + openTextHeight + _linesHeight;
