if (!instance_exists(owner))
    exit;

with (target)
{
    if (object_is_ancestor(object_index, o_unit) && !object_is_ancestor(object_index, o_vamp))
    {
        scr_temp_effect_update(other.object_index, id, "Fire_Resistance", -6, 6, 6);
        scr_temp_effect_update(other.object_index, id, "FMB", 6, 6, 6);
        
        if (scr_chance_value(33 - Fire_Resistance))
            scr_effect_create(5912, choose(2, 3), id, other.owner);
    }
}
