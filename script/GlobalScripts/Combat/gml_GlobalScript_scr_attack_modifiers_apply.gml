function scr_attack_modifiers_apply(arg0, arg1)
{
    var _id = id;
    var _size = ds_list_size(buffs);
    
    with (o_skill_passive)
    {
        if (is_open && owner == _id)
        {
            target = arg0;
            is_skill = arg1;
            event_user(10);
            target = -4;
        }
    }
    
    for (var i = 0; i < _size; i++)
    {
        with (ds_list_find_value(buffs, i))
        {
            attacker = _id;
            attacker_target = arg0;
            event_user(10);
        }
    }
    
    scr_skill_call_buff(3234, arg0, 0, 0, id);
    scr_skill_call_buff(6598, arg0, 0, 0, id);
    scr_skill_call_passive(375, arg0, id);
    scr_skill_call_passive(6719, arg0, id);
    
    if (scr_passive_skill_is_open(494, arg0))
        Armor_Piercing -= 10;
}
