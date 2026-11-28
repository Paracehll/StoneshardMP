function scr_fakeEnemyDestroy(arg0 = false, arg1 = true)
{
    with (instance_create_depth(x, y, 0, o_fake_NPC))
    {
        sprite_index = other.sprite_index;
        image_speed = other.image_speed;
        image_xscale = other.image_xscale;
        depth = other.depth;
    }
    
    scr_random_speech("paranoia_illusion", 100, 5376, true);
    
    if (arg1)
    {
        if (arg0)
            scr_psy_change("SanitySituational", 0.25, "fake_enemy_destroy");
        else
            scr_psy_change("SanitySituational", -1, "fake_enemy_destroy");
    }
    
    instance_destroy_enemy_not_execute(false, false);
}
