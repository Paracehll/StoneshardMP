debug_print("Cutscene start");
cutscene_on = true;

with (o_wormhole_mark)
    instance_destroy();

with (o_inventory)
    event_user(2);

scr_characterMenuClose(true);

with (o_skillmenu)
    event_user(2);

with (o_skill)
    is_activate = false;

with (o_player)
    lock_movement = false;

global.skill_select = false;
global.skill_activate = false;

with (o_container)
    event_user(15);

with (o_player)
    dont_stop_me_now = true;

with (o_gui_context)
    instance_destroy();

with (o_dialogue)
    is_activate = false;
