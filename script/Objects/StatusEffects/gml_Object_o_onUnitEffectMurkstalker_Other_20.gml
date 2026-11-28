with (owner)
{
    if (sprite_index != other.ownerSpriteIndexPrevious)
    {
        scr_onUnitEffectSpritesUpdate(other.id, sprite_index, sprite_index, sprite_index);
        other.ownerSpriteIndexPrevious = sprite_index;
    }
}

event_inherited();
