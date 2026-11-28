KD--;

if (sprite_index == s_firefx_end)
{
    instance_destroy();
}
else if (!KD)
{
    sprite_index = s_firefx_end;
    scr_set_lt();
}
