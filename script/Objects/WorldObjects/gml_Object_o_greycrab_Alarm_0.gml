alarm[0] = room_speed * 2;
tX += (irandom_range(-3, 3) * 26);
tY += (irandom_range(-3, 3) * 26);

if (!collision_point(tX, tY, o_coast_marker, 0, 0))
{
    alarm[0] = 1;
    tX = x;
    tY = y;
}
