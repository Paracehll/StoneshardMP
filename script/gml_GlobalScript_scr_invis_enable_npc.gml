function scr_invis_enable_npc(arg0 = true, arg1 = false)
{
    if (room == r_test)
        exit;
    
    scr_unitRenderHiddenUpdate(id, true);
    
    if (image_yscale != 0)
    {
        if (arg0)
        {
            with (instance_create_depth(x, y, 0, o_fake_NPC))
            {
                sprite_index = other.sprite_index;
                image_speed = other.image_speed;
                image_xscale = other.image_xscale;
                depth = other.depth;
                visible = other.visible;
            }
        }
        
        if (arg1)
        {
            instance_destroy_enemy_not_execute();
        }
        else
        {
            spawn_x = x;
            scr_change_coordinat(10000, y, id, true);
            image_yscale = 0;
            is_life = false;
            state = "transition";
            previous_target = -4;
        }
    }
}
