function scr_stone_spikes_get_dmg()
{
    var base_dmg = 3;
    return base_dmg * ((owner.Magic_Power + owner.Geomantic_Power) / 100);
}
