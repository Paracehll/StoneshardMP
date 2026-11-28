event_inherited();
var _linesHeight = lineHeight;

with (owner)
{
    other.title = name;
    
    if (info)
        other.actions = ds_list_find_value(global.other_hover, 3);
    
    other.attributesHeight = ds_list_size(mid_text) * other.fontDmgHeight;
    
    if (conditions)
        other.conditions = conditions_text;
    
    other.description = desc;
}

title = scr_stringInsertLineBreaks(title, minWidth, global.f_digits, textScale);
titleHeight = scr_stringGetHeightExt(title, minWidth, global.f_digits, textScale);

if (actions == "N/A")
{
    actionsHeight = 0;
}
else
{
    actions = scr_stringInsertLineBreaks(actions, minWidth, global.f_dmg, textScale);
    actionsHeight = scr_stringGetHeightExt(actions, minWidth, global.f_dmg, textScale);
}

if (conditions == "N/A")
{
    conditionsHeight = 0;
}
else
{
    scr_colorTextCreate(conditionsTextMap, conditions, 16777215, minWidth, textScale);
    conditionsHeight = ds_map_find_value(conditionsTextMap, "height");
}

scr_colorTextCreate(descriptionTextMap, description, make_colour_rgb(149, 121, 106), minWidth, textScale);
descriptionHeight = ds_map_find_value(descriptionTextMap, "height");

if (actionsHeight)
{
    if (attributesHeight)
        attributesHeight += spaceHeight;
}

if (attributesHeight || actionsHeight)
    _linesHeight += lineHeight;

if (conditionsHeight)
    _linesHeight += lineHeight;

contentWidth = minWidth;
contentHeight = titleHeight + attributesHeight + actionsHeight + conditionsHeight + descriptionHeight + _linesHeight;
