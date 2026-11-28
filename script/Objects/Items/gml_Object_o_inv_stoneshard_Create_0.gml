event_inherited();

if (instance_exists(o_verren))
    scr_quest_complete_until("Escape the Dungeon", "Talk with Companions");

frame = 0;
alpha = 0;
scr_consum_atr(340);
drop_gui_sound = 1144;
pickup_sound = 1145;
is_execute = false;
base_price = 0;
