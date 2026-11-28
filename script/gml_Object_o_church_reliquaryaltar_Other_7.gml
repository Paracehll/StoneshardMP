if (!is_execute)
{
    is_execute = true;
    sprite_index = new_sprite;
    image_speed = 0;
    scr_animation_blocker_delete();
    instance_create_depth(x, y, depth - 1, o_church_reliquaryaltar_hl);
}
