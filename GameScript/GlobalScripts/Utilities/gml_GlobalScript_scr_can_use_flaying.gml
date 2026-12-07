function scr_can_use_flaying(arg0)
{
    with (arg0)
        return can_resurrect && (typeID == "beast" || typeID == "arachnid" || scr_perkTriggerCallValue(UnknownEnum.Value_20, id) ?? false || object_is_ancestor(enemy_object_index, c_ghoul));
    
    return false;
}

enum UnknownEnum
{
    Value_20 = 20
}
