if (other.id == target && !is_execute)
{
    event_user(0);
    is_execute = true;
    instance_destroy();
}
