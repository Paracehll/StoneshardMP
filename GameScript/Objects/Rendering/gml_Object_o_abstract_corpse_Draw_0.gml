if (instance_exists(o_skill_butchering) && o_skill_butchering.is_activate && can_resurrect && scr_tile_distance_min(5376, id) == 1 && scr_is_ground(x, y) == 1 && collision_point(mouse_x, mouse_y, id, 0, 0) && scr_can_use_flaying(id))
    scr_draw_highlight(sprlight, image_index, false, true);
