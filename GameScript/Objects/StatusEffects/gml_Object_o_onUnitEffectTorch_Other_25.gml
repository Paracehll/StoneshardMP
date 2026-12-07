with (owner)
{
    var _spriteName = sprite_get_name(sprite_index);
    var _spriteIndexTorch = __asset_get_index(_spriteName + "_torch_arm");
    
    if (_spriteIndexTorch != -1)
    {
        other.spriteIndexStart = _spriteIndexTorch;
        other.spriteIndexLoop = _spriteIndexTorch;
        other.spriteIndexEnd = _spriteIndexTorch;
    }
    else
    {
        show_error_message("EFFECT TORCH FIRE", "Effect for sprite " + _spriteName + " not found!");
    }
}
