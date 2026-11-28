with (o_inventory)
{
    if (!active)
        event_user(0);
}

with (instance_create_depth(x, y, 0, o_skill_fill_the_bottle))
{
    parent = other.id;
    event_user(10);
}
