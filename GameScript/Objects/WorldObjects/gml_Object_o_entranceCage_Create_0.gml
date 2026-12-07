depth = -y + 20;
image_speed = 0;
alarm[0] = room_speed + 10;
culling = 2;
gridX = x div 26;
gridY = y div 26;
scr_collision_add(o_controller.newgrid, gridX + 1, gridY + 2);
scr_collision_add(o_controller.newgrid, gridX + 2, gridY + 2);
