var _childrenSpr = __asset_get_index(startcast_sprite_tag + state + "back");

if (sprite_exists(_childrenSpr))
{
    with (children)
        sprite_index = _childrenSpr;
}

var _sprite = __asset_get_index(startcast_sprite_tag + state);

if (_sprite)
    sprite_index = _sprite;
else
    instance_destroy();

scr_set_lt();
