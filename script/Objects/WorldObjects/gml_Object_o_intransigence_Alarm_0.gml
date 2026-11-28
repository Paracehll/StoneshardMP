scr_skill_call_buff(6075, owner);

if (instance_exists(owner))
{
    with (instance_create_depth(x, y, depth, o_intransigence_spawner))
    {
        owner = other.owner;
        name = other.name;
        event_user(0);
    }
}

with (owner)
{
    scr_effect_create(3565, 2, id, id);
    
    with (scr_guiAnimation(1151, 1, 1, 0))
        scr_set_lt();
}

event_inherited();

with (o_player)
    alarm[1] /= 2;
