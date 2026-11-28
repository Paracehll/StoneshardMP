if (sprite_index != s_archon_chargemarks_end)
{
    sprite_index = s_archon_chargemarks_loop;
    scr_set_lt();
}
else
{
    instance_destroy();
}
