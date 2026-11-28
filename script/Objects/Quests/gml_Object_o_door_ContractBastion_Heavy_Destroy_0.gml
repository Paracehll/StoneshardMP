event_inherited();

repeat (3 + random(3))
{
    with (instance_create_depth(x + 13, y + 13, 0, o_boards))
    {
        direction = other.drawdir + random_range(-5, 5);
        speed = 5 + random(20);
        sprite_index = s_metal_board_crate;
    }
}
