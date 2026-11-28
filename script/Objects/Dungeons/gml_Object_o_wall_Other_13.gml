if (!scr_pat_prototype(x, y, 0, -1) && scr_pat_prototype(x, y - 26, 0, -1))
    image_alpha = 0.5;
else
    image_alpha = 1;

if (!scr_pat_prototype(x, y, -1, 0))
{
    if (!scr_pat_prototype(x, y, 0, 1))
        image_index = 8;
}

if (!scr_pat_prototype(x, y, 0, 1))
{
    if (!scr_pat_prototype(x, y, 1, 0))
        image_index = 7;
}

if (!scr_pat_prototype(x, y, -1, 0))
{
    if (!scr_pat_prototype(x, y, 0, -1))
        image_index = 6;
}

if (!scr_pat_prototype(x, y, 1, 0))
{
    if (!scr_pat_prototype(x, y, 0, -1))
        image_index = 5;
}

if (!scr_pat_prototype(x, y, -1, 1) && scr_pat_prototype(x, y, -1, 0) && scr_pat_prototype(x, y, 0, 1) && !scr_pat_prototype(x, y, 1, 0) && !scr_pat_prototype(x, y, 0, -1))
{
    image_index = 9;
}
else if (scr_pat_prototype(x, y, 0, 1) && !scr_pat_prototype(x, y, 1, 1) && scr_pat_prototype(x, y, 1, 0) && !scr_pat_prototype(x, y, -1, 0) && !scr_pat_prototype(x, y, 0, -1))
{
    image_index = 11;
}
else if (scr_pat_prototype(x, y, -1, 0) && !scr_pat_prototype(x, y, -1, -1) && scr_pat_prototype(x, y, 0, -1) && !scr_pat_prototype(x, y, 1, 0) && !scr_pat_prototype(x, y, 0, 1))
{
    image_index = 10;
    instance_destroy();
    scr_collision_clear(o_controller.newgrid, x / 26, y / 26);
    exit;
}
else if (scr_pat_prototype(x, y, 1, 0) && !scr_pat_prototype(x, y, 1, -1) && scr_pat_prototype(x, y, 0, -1) && !scr_pat_prototype(x, y, -1, 0) && !scr_pat_prototype(x, y, 0, 1))
{
    image_index = 12;
}
else if (!scr_pat_prototype(x, y, -1, 1) && scr_pat_prototype(x, y, -1, 0) && scr_pat_prototype(x, y, 0, 1) && !scr_pat_prototype(x, y, 0, -1))
{
    image_index = 21;
    instance_destroy();
    scr_collision_clear(o_controller.newgrid, x / 26, y / 26);
    exit;
}
else if (scr_pat_prototype(x, y, 0, 1) && !scr_pat_prototype(x, y, 1, 1) && scr_pat_prototype(x, y, 1, 0) && !scr_pat_prototype(x, y, 0, -1))
{
    image_index = 19;
    instance_destroy();
    scr_collision_clear(o_controller.newgrid, x / 26, y / 26);
    exit;
}
else if (scr_pat_prototype(x, y, -1, 0) && !scr_pat_prototype(x, y, -1, -1) && scr_pat_prototype(x, y, 0, -1) && !scr_pat_prototype(x, y, 1, 0))
{
    image_index = 22;
}
else if (scr_pat_prototype(x, y, 1, 0) && !scr_pat_prototype(x, y, 1, -1) && scr_pat_prototype(x, y, 0, -1) && !scr_pat_prototype(x, y, -1, 0))
{
    image_index = 20;
}
else if (scr_pat_prototype(x, y, -1, 0) && !scr_pat_prototype(x, y, -1, -1) && scr_pat_prototype(x, y, 0, -1) && !scr_pat_prototype(x, y, 0, 1))
{
    image_index = 26;
}
else if (scr_pat_prototype(x, y, 1, 0) && !scr_pat_prototype(x, y, 1, -1) && scr_pat_prototype(x, y, 0, -1) && !scr_pat_prototype(x, y, 0, 1))
{
    image_index = 25;
}
else if (!scr_pat_prototype(x, y, -1, 1) && scr_pat_prototype(x, y, -1, 0) && scr_pat_prototype(x, y, 0, 1) && !scr_pat_prototype(x, y, 1, 0))
{
    image_index = 23;
    
    with (collision_point(x - 26, y, o_wall, 0, 0))
    {
        instance_destroy();
        scr_collision_clear(o_controller.newgrid, x / 26, y / 26);
    }
    
    instance_destroy();
    scr_collision_clear(o_controller.newgrid, x / 26, y / 26);
    exit;
}
else if (scr_pat_prototype(x, y, 0, 1) && !scr_pat_prototype(x, y, 1, 1) && scr_pat_prototype(x, y, 1, 0) && !scr_pat_prototype(x, y, -1, 0))
{
    image_index = 24;
    
    with (collision_point(x + 26, y, o_wall, 0, 0))
    {
        instance_destroy();
        scr_collision_clear(o_controller.newgrid, x / 26, y / 26);
    }
    
    instance_destroy();
    scr_collision_clear(o_controller.newgrid, x / 26, y / 26);
    exit;
}
else if (!scr_pat_prototype(x, y, -1, 1) && scr_pat_prototype(x, y, -1, 0) && scr_pat_prototype(x, y, 0, 1))
{
    image_index = 40;
}
else if (scr_pat_prototype(x, y, 0, 1) && !scr_pat_prototype(x, y, 1, 1) && scr_pat_prototype(x, y, 1, 0))
{
    image_index = 43;
}
else if (scr_pat_prototype(x, y, -1, 0) && !scr_pat_prototype(x, y, -1, -1) && scr_pat_prototype(x, y, 0, -1))
{
    image_index = 38;
}
else if (scr_pat_prototype(x, y, 1, 0) && !scr_pat_prototype(x, y, 1, -1) && scr_pat_prototype(x, y, 0, -1))
{
    image_index = 42;
}
else if (scr_hor_patern(x, y))
{
    if (scr_pat_prototype(x, y, 1, 0))
    {
        image_index = 14;
    }
    else if (scr_pat_prototype(x, y, -1, 0))
    {
        image_index = 13;
    }
    else
    {
        image_index = 17;
        instance_destroy();
        scr_collision_clear(o_controller.newgrid, x / 26, y / 26);
        exit;
    }
}
else if (scr_vert_patern(x, y))
{
    if (scr_pat_prototype(x, y, 0, 1))
    {
        image_index = 16;
    }
    else if (scr_pat_prototype(x, y, 0, -1))
    {
        image_index = 15;
    }
    else
    {
        image_index = 18;
        instance_destroy();
        scr_collision_clear(o_controller.newgrid, x / 26, y / 26);
        exit;
    }
}
else if (!scr_pat_prototype(x, y, 0, 1) && !scr_pat_prototype(x, y, -1, 0) && !scr_pat_prototype(x, y, 1, 0))
{
    image_index = 1;
}
else if (!scr_pat_prototype(x, y, 0, -1) && !scr_pat_prototype(x, y, -1, 0) && !scr_pat_prototype(x, y, 1, 0))
{
    image_index = 2;
    instance_destroy();
    scr_collision_clear(o_controller.newgrid, x / 26, y / 26);
    exit;
}
else if (!scr_pat_prototype(x, y, 1, 0) && !scr_pat_prototype(x, y, 0, -1) && !scr_pat_prototype(x, y, 0, 1))
{
    image_index = 3;
    instance_destroy();
    scr_collision_clear(o_controller.newgrid, x / 26, y / 26);
    exit;
}
else if (!scr_pat_prototype(x, y, -1, 0) && !scr_pat_prototype(x, y, 0, -1) && !scr_pat_prototype(x, y, 0, 1))
{
    image_index = 4;
    instance_destroy();
    scr_collision_clear(o_controller.newgrid, x / 26, y / 26);
    exit;
}

if (scr_pat_prototype(x, y, -1, 0))
{
    if (scr_pat_prototype(x, y, 1, 0))
    {
        if (scr_pat_prototype(x, y, 0, 1))
        {
            if (!scr_pat_prototype(x, y, -1, 1))
            {
                if (!scr_pat_prototype(x, y, 1, 1))
                {
                    if (!scr_pat_prototype(x, y, 0, -1))
                        image_index = 27;
                    else
                        image_index = 35;
                }
            }
        }
    }
}

if (scr_pat_prototype(x, y, -1, 0))
{
    if (scr_pat_prototype(x, y, 1, 0))
    {
        if (scr_pat_prototype(x, y, 0, -1))
        {
            if (!scr_pat_prototype(x, y, -1, -1))
            {
                if (!scr_pat_prototype(x, y, 1, -1))
                {
                    if (!scr_pat_prototype(x, y, 0, 1))
                        image_index = 28;
                    else
                        image_index = 34;
                }
            }
        }
    }
}

if (scr_pat_prototype(x, y, 0, -1))
{
    if (scr_pat_prototype(x, y, 0, 1))
    {
        if (scr_pat_prototype(x, y, 1, 0))
        {
            if (!scr_pat_prototype(x, y, 1, -1))
            {
                if (!scr_pat_prototype(x, y, 1, 1))
                {
                    if (!scr_pat_prototype(x, y, -1, 0))
                        image_index = 31;
                    else
                        image_index = 58;
                }
            }
        }
    }
}

if (scr_pat_prototype(x, y, 0, -1))
{
    if (scr_pat_prototype(x, y, 0, 1))
    {
        if (scr_pat_prototype(x, y, -1, 0))
        {
            if (!scr_pat_prototype(x, y, -1, -1))
            {
                if (!scr_pat_prototype(x, y, -1, 1))
                {
                    if (!scr_pat_prototype(x, y, 1, 0))
                        image_index = 29;
                    else
                        image_index = 59;
                }
            }
        }
    }
}

if (scr_pat_prototype(x, y, 0, -1))
{
    if (scr_pat_prototype(x, y, 0, 1))
    {
        if (scr_pat_prototype(x, y, -1, 0))
        {
            if (scr_pat_prototype(x, y, 1, 0))
            {
                if (!scr_pat_prototype(x, y, -1, 1))
                {
                    if (!scr_pat_prototype(x, y, 1, -1))
                        image_index = 56;
                }
            }
        }
    }
}

if (scr_pat_prototype(x, y, 0, -1))
{
    if (scr_pat_prototype(x, y, 0, 1))
    {
        if (scr_pat_prototype(x, y, -1, 0))
        {
            if (scr_pat_prototype(x, y, 1, 0))
            {
                if (!scr_pat_prototype(x, y, -1, -1))
                {
                    if (!scr_pat_prototype(x, y, 1, 1))
                        image_index = 53;
                }
            }
        }
    }
}

if (!scr_pat_prototype(x, y, -1, 0))
{
    if (!scr_pat_prototype(x, y, 1, 0))
    {
        if (!scr_pat_prototype(x, y, 0, 1))
        {
            if (!scr_pat_prototype(x, y, 0, -1))
            {
                if (image_index == 1 || image_index == 2 || image_index == 3 || image_index == 4)
                    image_index = 45;
                
                instance_destroy();
                scr_collision_clear(o_controller.newgrid, x / 26, y / 26);
                exit;
            }
        }
    }
}

if (scr_pat_prototype(x, y, -1, 0))
{
    if (scr_pat_prototype(x, y, 1, 0))
    {
        if (scr_pat_prototype(x, y, 0, 1))
        {
            if (scr_pat_prototype(x, y, 0, -1))
            {
                if (!scr_pat_prototype(x, y, -1, 1))
                {
                    if (!scr_pat_prototype(x, y, 1, -1))
                    {
                        if (!scr_pat_prototype(x, y, 1, 1))
                        {
                            if (!scr_pat_prototype(x, y, -1, -1))
                                image_index = 46;
                        }
                    }
                }
            }
        }
    }
}

if (!scr_pat_prototype(x, y, 0, 1))
    edge_draw = true;
