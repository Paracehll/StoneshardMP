event_inherited();

with (upper)
    image_xscale = other.image_xscale;

if (ceil(image_index) == 16)
{
    if (!stoneshard_is_dropped)
    {
        stoneshard_is_dropped = true;
        
        with (scr_loot(4259, x, y, 100))
            event_user(2);
    }
}
