scr_dust_emition(12, 5, drawdir, 10, x, y);
scr_dust_emition(6, 4, drawdir, 20, x, y);
scr_bodypart();

with (o_villageDoorsEnter)
{
    if (position_tag == other.target)
    {
        image_xscale = 1;
        break;
    }
}
