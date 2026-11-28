event_inherited();

if (!instance_exists(o_lightingenchansment))
    instance_create_depth(x, y, 0, o_lightingenchansment);

stack = 1;
delay = duration;
buff_snd = 1997;
scr_buff_atr();
max_duration = 10;
have_duration = false;
