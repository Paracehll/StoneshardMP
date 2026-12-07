if (instance_exists(owner))
{
    if (owner.sprite_index == s_petrification_small)
        sprite_index = s_petrification_small_cracks;
    
    if (owner.sprite_index == s_petrification_big)
        sprite_index = s_petrification_big_cracks;
    
    image_index = clamp(image_index, 0, 8);
}
