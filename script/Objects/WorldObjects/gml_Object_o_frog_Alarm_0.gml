distance = irandom_range(25, 50);
height = irandom_range(10, 20);
dir = (point_distance(x, y, xstart, ystart) >= radius) ? point_direction(x, y, xstart, ystart) : irandom(360);
spd = irandom_range(5, 10);
percent = 0;
percentNormalized = 0;
startX = x;
startY = y;
endX = startX + lengthdir_x(distance, dir);
endY = startY + lengthdir_y(distance, dir);

if ((dir >= 0 && dir <= 45) || (dir >= 315 && dir <= 360))
{
    sprite_index = s_frog_side;
    shadowSpriteIndex = 2485;
    image_xscale = 1;
}
else if ((dir >= 270 && dir <= 315) || (dir >= 225 && dir <= 270))
{
    sprite_index = s_frog_front;
    shadowSpriteIndex = 13681;
    image_xscale = 1;
}
else if ((dir >= 180 && dir <= 225) || (dir >= 135 && dir <= 180))
{
    sprite_index = s_frog_side;
    shadowSpriteIndex = 2485;
    image_xscale = -1;
}
else if ((dir >= 90 && dir <= 135) || (dir >= 45 && dir <= 90))
{
    sprite_index = s_frog_back;
    shadowSpriteIndex = 17052;
    image_xscale = 1;
}
else if ((dir >= 0 && dir <= 45) || (dir >= 315 && dir <= 360))
{
    sprite_index = s_frog_side;
    shadowSpriteIndex = 2485;
    image_xscale = 1;
}

image_index = 0;
