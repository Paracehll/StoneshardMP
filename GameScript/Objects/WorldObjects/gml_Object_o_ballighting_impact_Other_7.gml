if (!instance_exists(owner))
{
    instance_destroy();
    exit;
}

image_alpha = scr_chance_value(20);

if (image_alpha > 0)
{
    sprite_index = choose(s_ballparts_onground01, s_ballparts_onground02, s_ballparts_onground03, s_ballparts_onground04);
    scr_set_lt();
}
else
{
    scr_disable_lt();
}
