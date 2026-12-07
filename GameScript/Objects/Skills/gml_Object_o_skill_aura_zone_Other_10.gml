with (o_unit)
{
    if (grid_x == (other.x div 26) && grid_y == (other.y div 26))
        other.target = id;
}

with (o_broken_stuff)
{
    if (grid_x == (other.x div 26) && grid_y == (other.y div 26))
        other.target = id;
}

if (target < 0)
    target = id;

event_user(1);
target = -4;
