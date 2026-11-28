global.bad_luck[1] = true;
event_inherited();

if (is_full_destroy)
{
    var _ally = scr_enemy_find_ally_target(false, false);
    
    with (scr_enemy_create(x, y, 2453, false))
    {
        sprite_index = __asset_get_index(sprite_get_name(other.default_sprite) + "_dead");
        default_sprite = sprite_index;
        spr = sprite_index;
        image_xscale = other.image_xscale;
        visible = other.visible;
        
        with (_ally)
            scr_effect_create(6123, 99, id, other.id);
    }
}
