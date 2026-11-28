event_inherited();
stack = 0;
stage = 1;
max_stage = 4;
image_speed = 0;
delay = duration;
buff_snd = 1210;
scr_buff_atr();
max_duration = 10;
attack_count = 0;
weapon = "2hStaff";
image_speed = 0;

if (global.hitcount == 1)
    image_index = attack_count + 1;
else
    image_index = 0;
