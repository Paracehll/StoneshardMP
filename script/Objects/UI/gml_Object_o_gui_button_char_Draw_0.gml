event_inherited();

with (o_player)
{
    if (scr_atr("AP"))
        scr_drawIndicator(other.x + 7, (other.y - 11) + (other.image_index == 1));
}
