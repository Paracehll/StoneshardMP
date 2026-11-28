event_inherited();

if (instance_exists(o_db_hunters_mark))
    scr_custom_loop_animation(5, 5, image_speed);
else
    sprite_index = s_huntermark_end;
