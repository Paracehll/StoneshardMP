var rand = random(10);
var xx = x + random_range(13, -13);
var yy = y;
part_particles_create(global.main_part, xx, yy, global.whitepart, 25);
scr_collision_clear(o_controller.newgrid, x / 26, y / 26);
wallgrid_remove(x / 26, y / 26, 1);
audio_play_sound(death_sound, 1, 0);
