with (instance_create_depth(x, y, 0, open_skill))
{
    show = false;
    interact_id = other.id;
    parent = other.open_consume;
    event_user(1);
}
