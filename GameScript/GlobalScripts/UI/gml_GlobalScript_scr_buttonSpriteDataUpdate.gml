function scr_buttonSpriteDataUpdate(arg0)
{
    sprite_index = arg0;
    
    if (sprite_index == s_settings_button_down)
        sprite_index = choose(s_settings_button_down, s_settings_button_down2, s_settings_button_down3);
    
    spriteDefault = sprite_index;
    spriteDeactivated = __asset_get_index(sprite_get_name(spriteDefault) + "_deactivated");
    spriteDeactivated = (spriteDeactivated == -1) ? spriteDefault : spriteDeactivated;
}
