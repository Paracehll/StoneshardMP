with (owner)
{
    if (!is_player(id))
    {
        visible = false;
        
        with (instance_create_depth(x, y, 0, o_fake_NPC))
        {
            sprite_index = other.sprite_index;
            image_speed = other.image_speed;
            image_xscale = other.image_xscale;
            depth = other.depth;
        }
        
        scr_change_coordinat(-1000, y, id, true);
        ai_is_on = false;
    }
    else
    {
        instance_destroy(other.id);
    }
}
