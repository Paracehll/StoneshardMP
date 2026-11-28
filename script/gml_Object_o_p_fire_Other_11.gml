if (!is_execute)
{
    Fire_Damage = 5;
    Bodypart_Target = choose("rlegs", "legs");
    event_inherited();
    var _owner = owner;
    
    with (target)
    {
        if (scr_chance_value(100 - Fire_Resistance))
        {
            with (scr_effect_update(5912, id, irandom_range(2, 3), 1))
                owner = _owner;
        }
        else
        {
            instance_destroy(other.id);
        }
    }
}
