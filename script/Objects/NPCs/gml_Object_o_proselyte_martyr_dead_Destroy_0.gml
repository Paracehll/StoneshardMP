event_inherited();

if (is_full_destroy)
{
    broke_inst = instance_create_depth(x, y, depth, o_martyr_corpse);
    scr_dust_emition(12, 5, drawdir, 10, x, y);
    scr_dust_emition(6, 4, drawdir, 20, x, y);
    scr_bodypart();
    
    with (o_b_blood_vow)
    {
        if (owner == other.id)
            instance_destroy();
    }
}
