alarm[0] = delay;
scr_camera_set_target(5376);
turn_count++;
self.__step(1473);
self.__step(769);

if (!instance_exists(o_npc_leif_merc01) && !instance_exists(o_npc_leif_merc02))
    instance_destroy();
