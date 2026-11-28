var _owner = owner;
var _name = scr_actionsLogGetNameSkill(id);

with (owner)
{
    scr_restore_hp(id, 0.09 * max_hp, _name);
    var _burning = scr_instance_exists_in_list(730);
    
    if (!scr_instance_exists_in_list(730))
    {
        scr_effect_create(730, 1, id, id);
    }
    else
    {
        with (_burning)
            event_user(0);
    }
}

with (target)
{
    with (instance_create_depth(x, y, 0, o_p_fire_burning_offering))
        owner = _owner;
    
    repeat (random_range(1, 3))
        instance_create_depth((x - 13) + random_range(-6, 6), (y - 13) + random_range(-6, 6), depth, o_burning_decails);
    
    if (sprite_index != -1)
    {
        with (instance_create_depth(x, y, depth, o_loot_effect_fire))
        {
            sprite_index = other.sprite_index;
            image_index = other.image_index;
            image_xscale = other.image_xscale;
            threshold = 0.3;
            scr_set_lt();
        }
    }
    
    instance_destroy();
}

instance_destroy();
