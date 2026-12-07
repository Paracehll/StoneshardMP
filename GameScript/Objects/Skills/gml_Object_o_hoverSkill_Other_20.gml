event_inherited();
var _linesHeight = lineHeight;

with (owner)
{
    event_user(7);
    var _space = scr_actionsLogGetSpace();
    var _KD = scr_get_value_Dmap(skill, "KD");
    other.title = name;
    other.titleKD = (_KD > 0 && _KD < 900) ? (scr_actionsLogGetSymbol("openRoundBracket") + string(_KD) + "~ly~" + "⧗" + "~/~" + scr_actionsLogGetSymbol("closeRoundBracket")) : "N/A";
    
    if (object_is_ancestor(object_index, o_skill_passive))
    {
        other.type = ds_list_find_value(global.skill_category, 2);
        other.typeColor = make_color_rgb(163, 183, 25);
    }
    else
    {
        var _typeList = scr_get_value_Dmap(skill, "Category");
        var _typeListSize = ds_list_size(_typeList);
        
        if (_typeListSize)
        {
            other.type = "";
            
            for (var _i = 0; _i < _typeListSize; _i++)
            {
                var _key = ds_list_find_value(_typeList, _i);
                other.type += ds_map_find_value_ext(global.skill_subtype, _key, "subtype[" + string(_key) + "]");
                
                if ((_i + 1) != _typeListSize)
                    other.type += (_space + "/" + _space);
            }
        }
        else
        {
            other.type = ds_list_find_value(global.skill_category, 1);
        }
        
        other.typeColor = make_colour_rgb(14, 215, 142);
    }
    
    other.typeMana = (MPcost > 0) ? (string(MPcost) + "~mpb~" + "⧘" + "~/~") : "N/A";
    other.typeKD = (maxKD > 0 && maxKD < 900) ? (string(maxKD) + "~ly~" + "⧗" + "~/~") : "N/A";
    other.attributesArray = scr_hoversGetSkillAttributes();
    var _connectedAttributesList = attribute;
    var _connectedAttributesListSize = ds_list_size(_connectedAttributesList);
    
    if (_connectedAttributesListSize)
    {
        var _colon = scr_actionsLogGetSymbol("colon");
        var _commaEnum = scr_actionsLogGetSymbol("commaEnum");
        other.connectedAttributes = ds_list_find_value(global.skill_mid_text, 8) + _colon + _space;
        
        for (var _i = 0; _i < _connectedAttributesListSize; _i++)
        {
            other.connectedAttributes += ("~w~" + string(ds_list_find_value(_connectedAttributesList, _i)) + "~/~");
            
            if ((_i + 1) != _connectedAttributesListSize)
                other.connectedAttributes += (_commaEnum + _space);
        }
    }
    else
    {
        other.connectedAttributes = "N/A";
    }
    
    other.useCondition = (!is_enemy_skill && info != "") ? info : "N/A";
    other.description = scr_parse_atr_text(text_map, desc);
    other.unlockCondition = scr_skill_reparse_locked();
}

titleHeight = scr_stringGetHeightExt(title, minWidth, global.f_digits, textScale);

if (titleKD == "N/A")
{
    titleKDHeight = 0;
}
else
{
    scr_colorTextCreate(titleKDTextMap, titleKD, 16777215, minWidth, textScale, global.f_digits);
    titleKDHeight = ds_map_find_value(titleKDTextMap, "height");
}

typeHeight = fontDmgHeight;

if (typeMana == "N/A")
{
    typeManaHeight = 0;
}
else
{
    scr_colorTextCreate(typeManaTextMap, typeMana, 16777215, minWidth, textScale);
    typeManaHeight = ds_map_find_value(typeManaTextMap, "height");
}

if (typeKD == "N/A")
{
    typeKDHeight = 0;
}
else
{
    scr_colorTextCreate(typeKDTextMap, typeKD, 16777215, minWidth, textScale);
    typeKDHeight = ds_map_find_value(typeKDTextMap, "height");
}

attributesHeight = (array_length(attributesArray) / 3) * fontDmgHeight;

if (connectedAttributes == "N/A")
{
    connectedAttributesHeight = 0;
}
else
{
    scr_colorTextCreate(connectedAttributesTextMap, connectedAttributes, make_colour_rgb(157, 154, 154), minWidth, textScale);
    connectedAttributesHeight = ds_map_find_value(connectedAttributesTextMap, "height");
}

if (useCondition == "N/A")
    useConditionHeight = 0;
else
    useConditionHeight = scr_stringGetHeightExt(useCondition, minWidth, global.f_dmg, textScale);

scr_colorTextCreate(descriptionTextMap, description, make_colour_rgb(157, 154, 154), minWidth, textScale);
descriptionHeight = ds_map_find_value(descriptionTextMap, "height");

if (unlockCondition == "N/A")
{
    unlockConditionHeight = 0;
}
else
{
    scr_colorTextCreate(unlockConditionTextMap, unlockCondition, make_colour_rgb(172, 60, 81), minWidth, textScale);
    unlockConditionHeight = ds_map_find_value(unlockConditionTextMap, "height");
}

if (attributesHeight)
{
    if (connectedAttributesHeight || useConditionHeight)
        attributesHeight += spaceHeight;
}

if (connectedAttributesHeight)
{
    if (useConditionHeight)
        connectedAttributesHeight += spaceHeight;
}

if (attributesHeight || connectedAttributesHeight || useConditionHeight)
    _linesHeight += lineHeight;

if (unlockConditionHeight)
    _linesHeight += lineHeight;

contentWidth = minWidth;
contentHeight = titleHeight + typeHeight + attributesHeight + connectedAttributesHeight + useConditionHeight + descriptionHeight + unlockConditionHeight + _linesHeight;
