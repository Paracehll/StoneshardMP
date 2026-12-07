event_inherited();
event_user(5);

with (object_index)
{
    if (id != other.id)
        instance_destroy();
}

if (is_load)
{
    if (stage && stage < 4)
        stage--;
}
