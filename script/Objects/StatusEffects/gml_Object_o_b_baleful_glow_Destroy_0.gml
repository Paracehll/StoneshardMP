if (instance_exists(owner) && owner.HP <= 0)
{
    with (o_enemy_pass_living_in_the_light)
        event_user(3);
}

event_inherited();
