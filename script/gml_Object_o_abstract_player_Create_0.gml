if (instance_number(object_index) > 1)
{
    instance_destroy();
    exit;
}

x = scr_atr("localX", x);
y = scr_atr("localY", y);
image_xscale = scr_atr("image_xscale", image_xscale);
scr_atr_set_simple("localX", undefined);
scr_atr_set_simple("localY", undefined);
scr_atr_set_simple("image_xscale", undefined);

if (global.position_tag != "NA")
{
    with (o_position_starter)
    {
        if (global.position_tag == position_tag)
        {
            other.x = floor(x);
            other.y = floor(y);
            other.image_xscale = sign(image_xscale);
            break;
        }
    }
    
    global.position_tag = "NA";
}

alarm[0] = (0 || global.playerGridX == -4) ? 8 : 1;
