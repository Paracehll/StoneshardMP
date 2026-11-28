alarm[0] = (room_speed * 4) + irandom(room_speed * 10);

if (visible && image_alpha == 1)
{
    with (instance_create_depth(x + irandom_range(-10, 30), (y - (sprite_height / 2)) + irandom_range(-10, 10), 0, o_oak_leaf))
    {
        owner = other.id;
        yy = owner.y + 13;
    }
}
