with (o_player)
    other.duration = round(scr_atr("Hunger")) + 1;

if (global.hungerbuff == 0 || instance_exists(o_db_hunger))
    instance_destroy();

image_alpha = 0.75;
