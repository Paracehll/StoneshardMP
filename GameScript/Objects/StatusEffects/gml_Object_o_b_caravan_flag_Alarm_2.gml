event_inherited();

with (object_index)
{
    if (id != other.id)
        instance_destroy();
}

event_user(5);
