scr_cutscene_stop();
instance_destroy(o_dialogue);

with (o_verren_SimpleNPC)
    scr_dialogue_start("prologue_tavern_2");

event_inherited();
instance_destroy(background);
