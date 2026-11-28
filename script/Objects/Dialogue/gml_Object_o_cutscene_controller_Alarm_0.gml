with (o_verren_cart)
{
    x = xstart;
    y = ystart;
    scr_change_coordinat(x, y + 52, id, true);
    scr_npc_change_animation(9965);
    ai_is_on = false;
    image_xscale = 1;
    depth_add = 15;
}

event_user(0);
