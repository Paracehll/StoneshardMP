if (!perkIsOpen)
{
    draw_sprite_ext(perkSpriteIndex, 1, x, y, 1, 1, 0, c_gray, 1);
    draw_sprite(s_lockedtier, 0, x, y);
}
else
{
    draw_sprite(perkSpriteIndex, 0, x, y);
}

if (hoverID != -4)
    draw_self();
