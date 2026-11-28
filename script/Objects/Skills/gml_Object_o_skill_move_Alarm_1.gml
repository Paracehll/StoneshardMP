with (o_player)
    lock_movement = false;

range = 1;

if (instance_exists(o_dialogue))
{
    event_user(15);
    exit;
}

event_user(2);
