var _offsetY = 0;
draw_sprite_ext(logoSprite, logoImageIndex, x + (image_xscale / 2), y + (logoHeight / 2), 1, 1, 0, c_white, max(alpha, maxAlpha));
_offsetY += (logoHeight + spaceHeight);

if (steamHeight)
{
    scr_drawText(x, y + _offsetY + (steamHeight / 2), steamText, 16777215, 0, 1, global.f_digits, 0.5, alpha);
    draw_sprite_ext(steamLogoSprite, 0, x + steamTextWidth + steamTextSpace, y + _offsetY, 1, 1, 0, c_white, alpha);
}

logoImageIndex = scr_approach(logoImageIndex, logoImageNumber, logoImageSpeed);

if (logoImageIndex == logoImageNumber)
{
    alpha = scr_approach(alpha, maxAlpha, 0.05);
    
    if (maxAlpha)
    {
        if (alpha == 1 && !alarm[1])
            alarm[1] = delay;
    }
    else if (alpha == 0)
    {
        instance_destroy();
    }
}
