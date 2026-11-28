event_inherited();
scr_buff_atr();
new_buff = -4;
percent = 0.2;
chance = 20;
stack = 1;
intoxication_chance = 0;
buff_snd = 1247;
effect_id = -4;
stage = 1;
previousStage = stage;
max_stage = 4;
have_stages = true;
drunk_effect = -4;

changeDuration = function(arg0)
{
    duration += arg0;
    
    if (duration <= 0)
        instance_destroy();
};
