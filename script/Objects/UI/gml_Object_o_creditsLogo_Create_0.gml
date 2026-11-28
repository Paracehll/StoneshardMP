x = -10000;
y = -10000;
alpha = 0;
maxAlpha = 1;
delay = room_speed * 5;
logoSprite = 7073;
logoWidth = sprite_get_width(logoSprite);
logoHeight = sprite_get_height(logoSprite);
logoImageNumber = sprite_get_number(logoSprite) - 1;
logoImageIndex = 0;
logoImageSpeed = 0.25;

if (global.mainMenuRoom == 5)
{
    active = true;
    spaceHeight = 10;
    steamText = ds_list_find_value(global.button_hover, 72);
    steamTextWidth = scr_stringGetWidth(steamText, global.f_digits);
    steamTextSpace = 10;
    steamLogoSprite = 7119;
    steamLogoWidth = sprite_get_width(steamLogoSprite);
    steamWidth = steamTextWidth + steamTextSpace + steamLogoWidth;
    steamHeight = sprite_get_height(steamLogoSprite);
}
else
{
    active = false;
    spaceHeight = 0;
    steamWidth = 0;
    steamHeight = 0;
    alpha = 1;
    delay /= 2;
}

image_xscale = max(logoWidth, steamWidth);
image_yscale = logoHeight + spaceHeight + steamHeight;
