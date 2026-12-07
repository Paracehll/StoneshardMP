borderLeft = global.border_tl.x * 52;
borderTop = global.border_tl.y * 52;
borderRight = global.border_dr.x * 52;
borderBottom = global.border_dr.y * 52;

if (!scr_isInBoundsSprite(borderLeft, borderTop, borderRight, borderBottom))
{
    instance_destroy();
    exit;
}

var spriteUpIndex;

switch (sprite_index)
{
    case s_grock01:
        spriteUpIndex = 17028;
        break;
    
    case s_gmount01:
        spriteUpIndex = 2469;
        break;
    
    case s_gmount02:
        spriteUpIndex = 15335;
        break;
    
    case s_gmount03:
        spriteUpIndex = 4185;
        break;
    
    case s_gmount04:
        spriteUpIndex = 4668;
        break;
    
    case s_gmount05:
        spriteUpIndex = 15728;
        break;
}

scr_glmap_addSpriteInArray(global.glmapBatchArrayMountBottom, x, y, sprite_index, image_index, sprite_width, sprite_height, image_xscale, image_yscale);
scr_glmap_addSpriteInArray(global.glmapBatchArrayMountTop, x, y, spriteUpIndex, image_index, sprite_width, sprite_height, image_xscale, image_yscale);
scr_glmap_addSpriteInPaperArray(global.glmapBatchArrayPaperMountBottom, x, y, sprite_index, image_index, sprite_width, sprite_height, image_xscale, image_yscale);
scr_glmap_addSpriteInPaperArray(global.glmapBatchArrayPaperMountTop, x, y, spriteUpIndex, image_index, sprite_width, sprite_height, image_xscale, image_yscale);
event_inherited();
