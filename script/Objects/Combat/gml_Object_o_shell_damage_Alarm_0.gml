if (instance_exists(target))
{
    if (!is_visible(target) && !is_visible(owner))
    {
        if (instance_exists(target) && x == target_x && y == target_y)
        {
            target_x = target.x;
            target_y = target.y;
        }
        
        x = target_x;
        y = target_y;
        visible = false;
    }
}
