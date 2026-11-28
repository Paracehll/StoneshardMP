event_inherited();

with (connectionsRender)
{
    guiVisibility = true;
    scr_guiVisibleUpdate(id, guiVisibility);
    sprite_index = s_point;
    image_xscale = other.sprite_width;
    image_yscale = other.sprite_height;
    scr_guiSizeUpdate(id, sprite_width, sprite_height);
    event_user(0);
}
