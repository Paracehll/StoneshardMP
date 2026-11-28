with (o_player)
    other.duration = round(scr_atr("Thirsty")) + 1;

if (global.thirstbuff == 0 || instance_exists(o_db_thirst))
    instance_destroy();

image_alpha = 0.75;
