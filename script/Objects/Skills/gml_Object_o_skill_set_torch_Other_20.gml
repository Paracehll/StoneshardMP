event_inherited();

with (o_inv_slot)
    image_alpha = 0.25;

with (o_inv_torch)
{
    if (scr_inv_atr("Duration", 0) > 0)
        image_alpha = 1;
}
