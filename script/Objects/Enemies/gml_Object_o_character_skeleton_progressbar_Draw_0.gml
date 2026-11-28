var _currentProgress = math_round(spriteProgressWidth * (currentValue / 100));
var _progressTopLine = _currentProgress;
var _progressBottomLine = _currentProgress;
var _spriteProgress = spriteProgressGreen;

if (!stability || bleeding)
    _spriteProgress = spriteProgressRed;

if (changeLine)
    _progressTopLine = math_round(progress);
else
    _progressBottomLine = math_round(progress);

_progressBottomLine = min(spriteProgressWidth, _progressBottomLine + (_currentProgress > 0));
scr_drawText(x + 1, y - 11, textBodyPart, disabled ? make_color_rgb(74, 72, 86) : 16777215);
draw_self();

if (currentValue <= 0)
    draw_sprite(spriteBorderRed, 0, x, y);

draw_sprite_part(_spriteProgress, 1, 0, 0, _progressBottomLine, spriteProgressHeight, x + 3, y + 2);
draw_sprite_part(_spriteProgress, 0, 0, 0, _progressTopLine, spriteProgressHeight, x + 3, y + 2);

if (enter)
    draw_sprite_ext(spriteHover, 0, x + 3, y + 2, image_xscale, image_yscale, image_angle, image_blend, 0.06);

if (disabled)
    draw_sprite_ext(sprite_index, 1, x, y, image_xscale, image_yscale, image_angle, image_blend, 0.4);

progress = lerp(progress, _currentProgress, lerpSpeed);
