event_inherited();

with (owner)
{
    if (!can_drop_loot)
    {
        if ((image_index != 0 && image_index != 4) && (!is_two_hand_drop || (image_index != 1 && image_index != 5)))
        {
            __dsDebuggerListClear(other.ownerBodyPartsList);
            
            if (variable_instance_exists(id, "enemyTag"))
            {
                var _name = name;
                scr_param(string(enemyTag) + " NH", false);
                name = _name;
            }
            
            if (!scr_instance_exists_in_list(3141))
                scr_effect_create(3141, -1, id, id);
        }
    }
}
