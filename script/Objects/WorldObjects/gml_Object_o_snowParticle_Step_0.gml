event_inherited();
parallaxOffsetX += ((global.cameraPreviousX - global.cameraX) * parallaxModifier);
parallaxOffsetY += ((global.cameraPreviousY - global.cameraY) * parallaxModifier);
global.cameraPreviousX = global.cameraX;
global.cameraPreviousY = global.cameraY;
startX += hspd;
startY += vspd;
x = global.cameraX + startX + parallaxOffsetX;
y = global.cameraY + startY + parallaxOffsetY;
parallaxOffsetX = lerp(parallaxOffsetX, 0, parallaxLerp);
parallaxOffsetY = lerp(parallaxOffsetY, 0, parallaxLerp);

if (appeared)
{
    if (image_alpha == 0)
        instance_destroy();
    else
        image_alpha -= alphaStep;
}
else if (image_alpha == 1)
{
    if (lifeTime != 0)
        lifeTime--;
    else
        appeared = true;
}
else
{
    image_alpha += alphaStep;
}
