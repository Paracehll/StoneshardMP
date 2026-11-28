if (update_depth)
    depth = (-y + 15) - (targ_y - y) - depthshift;
else
    depth = depthshift;

if (speed == 0)
{
    isGround = scr_is_ground(x, y);
    
    if (visible && !isGround)
    {
        visible = false;
        dropToShallow();
    }
}

grid_x = x div 26;
grid_y = y div 26;
