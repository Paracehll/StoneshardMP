if (!is_activate)
{
    scr_put_out_the_fire_on_tile();
    wallgrid_add(x div 26, y div 26, 1);
    scr_tile_mark_prev_validate();
    is_activate = true;
}
