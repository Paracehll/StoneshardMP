event_inherited();

with (o_container_parent)
{
    if (parent == other.id)
        event_perform(ev_alarm, 0);
}
