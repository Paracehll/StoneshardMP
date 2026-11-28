if (other.id == target && !is_execute)
{
    if (point_distance(x, y, target.x, target.y) < 13)
    {
        event_user(1);
        is_execute = true;
        instance_destroy();
        
        with (other.id)
            alarm[0] = room_speed;
    }
}
