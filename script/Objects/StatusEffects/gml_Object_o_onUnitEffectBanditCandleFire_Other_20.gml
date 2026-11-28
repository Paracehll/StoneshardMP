if (!scr_onUnitEffectExists(owner, 2444))
{
    with (owner)
    {
        if (sprite_index != other.ownerSpriteIndexPrevious)
        {
            var _spriteName = sprite_get_name(sprite_index);
            var _spriteIndexFire = __asset_get_index(_spriteName + "_candle_fire");
            
            if (_spriteIndexFire != -1)
                scr_onUnitEffectSpritesUpdate(other.id, _spriteIndexFire, _spriteIndexFire, _spriteIndexFire);
            
            other.ownerSpriteIndexPrevious = sprite_index;
        }
    }
    
    event_inherited();
}
