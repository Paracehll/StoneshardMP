var _idName = ds_map_find_value(data, "idName");
var _space = scr_actionsLogGetSpace();
var weap_name = scr_text_exeption(global.weapon_name, _idName);
var _char = "";

if (ds_map_find_value(data, "key") != "")
    _char = scr_string_get_part(scr_text_exeption(global.prefix_text, ds_map_find_value(data, "key")));

if (ds_map_find_value(data, "quality") == UnknownEnum.Value_5)
{
    if (global.language == 1)
    {
        _char = scr_stringTransformFirst(_char);
        weap_name = scr_stringTransformFirst(weap_name);
    }
    
    var _name;
    
    if (global.language == 5 || global.language == 8 || global.language == 6)
        _name = scr_stringTransformFirst(weap_name, true) + _space + _char + _space + scr_stringTransformFirst(scr_string_get_part(ds_list_find_value(global.rar_text, 5)));
    else
        _name = scr_stringTransformFirst(scr_string_get_part(ds_list_find_value(global.rar_text, 5)), true) + _space + _char + _space + weap_name;
    
    ds_map_replace(data, "Name", _name);
    
    if (object_index == o_inv_slot)
    {
        var _cursedList = ds_map_find_value(data, "Curse");
        var _cursedKey = ds_list_find_value(_cursedList, 0);
        cursedName = ds_map_find_value(global.curse_name, _cursedKey);
        cursedDesc = ds_map_find_value(global.curse_desc, _cursedKey);
    }
}
else if (ds_map_find_value(data, "key") == "")
{
    ds_map_replace(data, "Name", weap_name);
}
else
{
    if (global.language == 1)
        weap_name = scr_stringTransformFirst(weap_name);
    
    if (global.language == 5 || global.language == 8 || global.language == 6)
        ds_map_replace(data, "Name", weap_name + _space + _char);
    else
        ds_map_replace(data, "Name", _char + _space + weap_name);
}

var _pretype = string_extract(ds_map_find_value(data, "Suffix"), " ", 1);
var _type_text = scr_text_exeption(global.weapon_type, _pretype);
var pos = string_extract(ds_map_find_value(data, "Suffix"), " ", 0);
var _armor_class = "";

if (ds_map_find_value(data, "Metatype") == "Armor" && type != "Ring" && type != "Amulet" && type != "Waist")
{
    _armor_class = ds_map_find_value(global.armor_class, Weight);
    
    if (__is_undefined(_armor_class))
    {
        _armor_class = "";
    }
    else
    {
        _armor_class = scr_string_get_part(_armor_class, 1);
        _armor_class += _space;
    }
}

if (global.language == 5 || global.language == 8 || global.language == 6)
    type_text = scr_stringTransformFirst(_type_text) + _space + _armor_class + scr_string_get_part(ds_list_find_value(global.rar_text, pos), 1);
else
    type_text = scr_stringTransformFirst(scr_string_get_part(ds_list_find_value(global.rar_text, pos), 1)) + _space + _armor_class + _type_text;

if (object_index == o_inv_slot)
    desc = string(ds_map_find_value(global.weapon_desc, _idName));

enum UnknownEnum
{
    Value_5 = 5
}
