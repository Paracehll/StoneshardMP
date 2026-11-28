event_inherited();

if (stage == 1)
{
    instance_destroy();
    exit;
}

stage -= 1;
event_user(5);
