function scr_playerSpriteEffectsUpdate(arg0, arg1, arg2, arg3 = 0, arg4 = 0)
{
    with (arg0)
    {
        var _effectsArrayLength = array_length(effects_sprites_ids_array);
        
        for (var _i = 0; _i < _effectsArrayLength; _i++)
            scr_onUnitEffectDestroy(effects_sprites_ids_array[_i], false);
        
        effects_sprites_ids_array = [];
        var _spriteIndexAnimation = (arg1 == -4) ? -1 : __asset_get_index(sprite_get_name(arg1) + "_anim");
        
        if (_spriteIndexAnimation != -1)
        {
            var _effectID = scr_onUnitEffectCreate(5376, 2724, -1);
            
            with (_effectID)
            {
                if (spriteIndexLoop != _spriteIndexAnimation)
                {
                    var _spriteIndexOffsetX = sprite_get_xoffset(arg1);
                    var _spriteIndexOffsetY = sprite_get_yoffset(arg1);
                    var _spriteIndexLT = __asset_get_index(sprite_get_name(_spriteIndexAnimation) + "_lt");
                    
                    if (_spriteIndexLT == -1)
                    {
                        hasLight = false;
                    }
                    else
                    {
                        sprite_set_offset(_spriteIndexLT, _spriteIndexOffsetX, _spriteIndexOffsetY);
                        hasLight = true;
                    }
                    
                    sprite_set_offset(_spriteIndexAnimation, _spriteIndexOffsetX, _spriteIndexOffsetY);
                    scr_onUnitEffectStateUpdate(id, -1);
                    scr_onUnitEffectSpritesUpdate(id, _spriteIndexAnimation, _spriteIndexAnimation, _spriteIndexAnimation);
                    scr_onUnitEffectStateUpdate(id, 1);
                }
            }
            
            array_push(effects_sprites_ids_array, _effectID);
        }
    }
}
