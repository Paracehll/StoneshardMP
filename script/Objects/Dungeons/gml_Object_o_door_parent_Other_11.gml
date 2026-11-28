event_inherited();

with (o_player)
{
    var key = scr_choose_body_part(choose("lhand", "rhand", "legs", "rlegs"));
    
    if (scr_inv_param("DMG") == 0)
        scr_injuryChange(id, key, -3);
}
