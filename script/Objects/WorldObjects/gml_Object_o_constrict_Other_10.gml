scr_damage_init();

if (instance_exists(owner) && instance_exists(target))
{
    event_inherited();
    var _constrict = false;
    
    with (target)
    {
        if (object_is_ancestor(object_index, o_unit))
        {
            if (faction_key != "Vampire")
            {
                _constrict = true;
                scr_effect_create(2974, 8, id, other.owner);
            }
        }
    }
    
    with (owner)
        scr_skill_set_animation(1904, "constrict");
    
    if (!disable)
    {
        with (instance_create_depth(target.x + irandom_range(-4, 4), target.y + irandom_range(-4, 4), 0, o_constrict_impact))
        {
            angle = other.angle;
            owner = other.owner;
        }
    }
}
