stage = 1;
event_inherited();

if (!is_load)
    event_user(11);

if (instance_exists(target))
{
    target_x = target.xx;
    target_y = target.yy;
}
