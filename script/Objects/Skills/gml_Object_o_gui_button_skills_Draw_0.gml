event_inherited();

with (o_player)
{
    if (scr_atr("SP"))
        scr_drawIndicator(other.x + 7, (other.y - 11) + (other.image_index == 1));
}
