if (sprite_index != s_chaos_warning_end)
{
    sprite_index = s_chaos_warning_loop;
    scr_set_lt();
}
else if (sprite_index == s_chaos_warning_end)
{
    instance_destroy();
}
