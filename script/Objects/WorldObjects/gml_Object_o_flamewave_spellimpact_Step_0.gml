event_inherited();

if (len > 0)
    len /= 1.2;

image_angle = lerp(image_angle, target_angle, 0.2);
image_yscale = lerp(image_yscale, target_yscale, 0.2);

if (image_index > 4 && !is_execute)
{
    if (is_player(owner))
        scr_allturn();
    
    with (o_flamewave_spellimpact)
    {
        if (owner == other.owner)
        {
            is_execute = true;
            skip_turn = false;
        }
    }
}
