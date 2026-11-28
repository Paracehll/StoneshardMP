function scr_perkGetText(arg0)
{
    var _key = string_delete(arg0, 1, 7);
    return [ds_map_find_value_ext(global.skill_name_text, _key, "perkName[" + string(_key) + "]"), ds_map_find_value_ext(global.skill_desc, _key, "perkDescription[" + string(_key) + "]")];
}
