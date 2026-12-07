function scr_lootTileFireEvent()
{
    if (!variable_instance_exists(id, "Material"))
        return false;
    
    if (!fireproof)
    {
        if (Material == "organic" || Material == "wood" || Material == "paper" || Material == "cloth" || Material == "leather")
        {
            if (sprite_index != -1)
            {
                with (instance_create_depth(x, y, depth, o_loot_effect_fire))
                {
                    sprite_index = other.sprite_index;
                    image_index = other.image_index;
                    image_xscale = other.image_xscale;
                }
            }
            
            scr_actionsLog("itemBurn", [scr_actionsLogGetNameItem(id)]);
            total_destroy = true;
            instance_destroy();
        }
    }
    
    if (object_index == o_loot_oil)
    {
        if (scr_is_ground(x, y))
            scr_audio_play_at(choose(971, 972, 973));
        else
            scr_audio_play_at(choose(124, 708, 230));
        
        scr_skill_explosion(scr_actionsLogGetName(id), 15, x + 13, y + 13);
        instance_destroy();
    }
}
