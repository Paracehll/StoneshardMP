if (sprite_index == s_RC_Deserter_headshot)
{
    instance_destroy_enemy_not_execute(true);
    
    with (corpse)
    {
        sprite_index = s_RC_Deserter_headshot;
        var _number = sprite_get_number(sprite_index);
        image_index = _number - 1;
        diss = 0;
        xx = x;
        yy = y;
    }
}
else
{
    event_inherited();
}
