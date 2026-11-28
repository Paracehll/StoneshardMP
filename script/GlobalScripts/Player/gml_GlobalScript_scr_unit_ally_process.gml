function scr_unit_ally_process(arg0, arg1, arg2 = true)
{
    var _owner = id;
    
    with (o_unit)
    {
        var _visible_validate = true;
        
        if (arg2)
            _visible_validate = visible;
        
        if (_visible_validate && _owner != id)
        {
            if (!arg0 || !object_is_ancestor(object_index, o_bandit_dog_parent))
            {
                if (faction_key == other.faction_key && scr_enemy_vision_check(id, _owner.id))
                    arg1(id, _owner);
            }
        }
    }
}
