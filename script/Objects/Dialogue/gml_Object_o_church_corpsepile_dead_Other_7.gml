if (!is_execute)
{
    sprite_index = sprite_get_index(sprite_get_name(sprite_index) + "_loop");
    is_execute = true;
}

scr_set_lt();
