event_inherited();

if (!instance_exists(owner))
    exit;

if (is_open)
{
    var _miss_hp = 0;
    var _stack = 0;
    
    with (target)
    {
        if (object_is_ancestor(object_index, o_unit))
        {
            _miss_hp = scr_percent_hp(0.2);
            var _is_player = is_player();
            
            with (o_wound)
            {
                if (target == other.id || (_is_player && is_player(target)))
                    _stack += form;
            }
            
            if (scr_instance_exists_in_list(5926))
                _stack++;
            
            if (scr_instance_exists_in_list(9611))
                _stack++;
            
            if (scr_instance_exists_in_list(5917))
                _stack++;
            
            if (scr_instance_exists_in_list(5922))
                _stack++;
            
            if (scr_instance_exists_in_list(5920))
                _stack++;
            
            if (scr_instance_exists_in_list(5918))
                _stack++;
        }
    }
    
    if (_miss_hp)
    {
        scr_temp_incr_atr("Bodypart_Damage", 12 * _miss_hp, 1, id, id);
        scr_temp_incr_atr("CRTD", 10 * _miss_hp, 1, id, id);
        scr_temp_incr_atr("Armor_Piercing", 5 * _miss_hp, 1, id, id);
    }
    
    if (_stack)
        scr_temp_incr_atr("CRT", 3 * _stack, 1, id, id);
}
