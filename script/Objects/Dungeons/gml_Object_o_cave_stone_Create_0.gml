event_inherited();
sprite_index = choose(s_cavestone_0, s_cavestone_1, s_cavestone_2, s_cavestone_3, s_cavestone_4, s_cavestone_5, s_cavestone_6);
depth = -y + 18;
scr_collision_add(o_controller.newgrid, floor(x / 26), floor(y / 26));
wallgrid_add(x / 26, y / 26, 1);
