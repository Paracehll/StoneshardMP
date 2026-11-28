event_inherited();
var _linesHeight = 0;

with (owner)
{
    other.title = title;
    other.type = type;
    other.typeColor = typeColor;
    other.effects = effects;
    other.itemsTextArray = itemsTextArray;
    other.itemsTextArrayLength = itemsTextArrayLength;
    other.requiredUpgradesCount = requiredUpgradesCount;
    other.description = description;
}

title = scr_stringInsertLineBreaks(title, minWidth, global.f_digits, textScale);
titleHeight = scr_stringGetHeightExt(title, minWidth, global.f_digits, textScale);
type = scr_stringInsertLineBreaks(type, minWidth, global.f_dmg, textScale);
typeHeight = scr_stringGetHeightExt(type, minWidth, global.f_dmg, textScale);
_linesHeight += lineHeight;
scr_colorTextCreate(effectsTextMap, effects, make_colour_rgb(157, 154, 154), minWidth, textScale);
effectsHeight = ds_map_find_value(effectsTextMap, "height");
_linesHeight += lineHeight;
itemsHeight = (itemsTextArrayLength / 2) * fontDmgHeight;

if (requiredUpgradesCount == 0)
{
    __dsDebuggerMapClear(requiredUpgradesTextMap);
    requiredUpgradesHeight = 0;
}
else
{
    var _otherUpgradesText = "~sy~" + string(requiredUpgradesCount) + "~/~" + scr_actionsLogGetSpace() + scr_pluralFormChoose(requiredUpgradesCount, ds_list_find_value(global.caravan_other_text, 5));
    requiredUpgradesText = ds_list_find_value(global.caravan_other_text, 4);
    requiredUpgradesText = scr_colorTextStringPlaceholdersReplace(requiredUpgradesText, [_otherUpgradesText]);
    scr_colorTextCreate(requiredUpgradesTextMap, requiredUpgradesText, make_colour_rgb(172, 60, 81), minWidth, textScale);
    requiredUpgradesHeight = ds_map_find_value(requiredUpgradesTextMap, "height");
    
    if (itemsHeight)
        itemsHeight += spaceHeight;
}

if (itemsHeight || requiredUpgradesHeight)
    _linesHeight += lineHeight;

description = scr_stringInsertLineBreaks(description, minWidth, global.f_dmg, textScale);
descriptionHeight = scr_stringGetHeightExt(description, minWidth, global.f_dmg, textScale);
contentWidth = minWidth;
contentHeight = titleHeight + typeHeight + effectsHeight + itemsHeight + requiredUpgradesHeight + descriptionHeight + _linesHeight;
