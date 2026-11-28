event_inherited();
scr_param("Summoned Zombie");
part_order = 0;
emo_death_sound = -4;
death_sound = choose(1920, 1921, 1922);
__dsDebuggerListClear(emo_sound);
ds_list_add(emo_sound, 1923, 1924, 1925, 1926);
alert_snd = -4;

if (instance_exists(o_vampire_archont_beast))
    HP = 0;
