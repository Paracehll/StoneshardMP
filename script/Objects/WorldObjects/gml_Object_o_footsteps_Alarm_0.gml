if (sprite_index != s_empty)
{
    visible = true;
    part_particles_create(global.main_part, x, y, global.whitepart, 3);
    var _collision = collision_point(x, y, o_footsteps, 0, true);
    
    if (_collision && _collision.sprite_index == sprite_index && _collision.image_index == image_index)
        instance_destroy(_collision);
}
