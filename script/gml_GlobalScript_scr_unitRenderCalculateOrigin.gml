function scr_unitRenderCalculateOrigin(arg0)
{
    with (arg0)
    {
        var _spriteIndexNext = sprite_index;
        var _imageIndexNext = scr_normalizeImageIndex(sprite_index, floor(image_index));
        
        if (sprite_exists(_spriteIndexNext) && (surfaceSpriteIndex != _spriteIndexNext || surfaceImageIndex != _imageIndexNext))
        {
            var _spriteDataTexture = sprite_get_data_on_texture(_spriteIndexNext, _imageIndexNext);
            var _spriteOffsetX = _spriteDataTexture[0];
            var _spriteOffsetY = _spriteDataTexture[1];
            var _spriteWidth = _spriteDataTexture[2];
            var _spriteHeight = _spriteDataTexture[3];
            var _spriteSizeMax = max(_spriteWidth, _spriteHeight);
            var _surfaceSize = max(80, ceil((_spriteSizeMax / 16) * 16) + 64);
            surfaceSpriteIndex = _spriteIndexNext;
            surfaceImageIndex = _imageIndexNext;
            surfaceSize = _surfaceSize * global.cameraScale;
            surfaceOriginX = ceil(_spriteOffsetX + ((_surfaceSize - _spriteWidth) / 2));
            surfaceOriginY = ceil(_spriteOffsetY + ((_surfaceSize - _spriteHeight) / 2));
        }
    }
}
