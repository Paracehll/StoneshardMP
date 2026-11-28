borderLeft = global.border_tl.x * 52;
borderTop = global.border_tl.y * 52;
borderRight = global.border_dr.x * 52;
borderBottom = global.border_dr.y * 52;

if (!scr_isInBoundsSprite(borderLeft, borderTop, borderRight, borderBottom))
{
    instance_destroy();
    exit;
}

scr_glmap_addSpriteInArray(global.glmapBatchArrayGround, x, y, sprite_index, image_index, sprite_width, sprite_height, image_xscale, image_yscale);
scr_glmap_addSpriteInPaperArray(global.glmapBatchArrayPaperGround, x, y, sprite_index, image_index, sprite_width, sprite_height, image_xscale, image_yscale);
event_inherited();
