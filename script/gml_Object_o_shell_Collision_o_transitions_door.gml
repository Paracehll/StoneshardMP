if (other.id == target && !is_execute)
{
    event_user(1);
    is_execute = true;
    instance_destroy();
}
