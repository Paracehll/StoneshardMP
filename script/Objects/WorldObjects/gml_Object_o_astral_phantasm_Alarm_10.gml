if (!instance_exists(o_player))
{
    alarm[10] = 1;
    exit;
}

if (is_sprite_duplicated == -1)
{
    is_sprite_duplicated = false;
    
    if (roomEntityIsLoaded)
    {
        alarm[10] = 5;
        exit;
    }
}

event_inherited();

if (instance_exists(owner))
{
    if (is_player(owner))
    {
        var _player_sprite_index = global.playerSpriteArray[0];
        sprite_index = sprite_duplicate((_player_sprite_index == -4) ? owner.sprite_index : global.playerSpriteArray[0]);
        is_sprite_duplicated = true;
    }
    else
    {
        sprite_index = owner.default_sprite;
    }
}

if (!sprite_exists(sprite_index))
    sprite_index = s_empty;

scr_units_sprites_init();
scr_unitRenderHiddenUpdate(id, false);
