function scr_stone_spikes_get_hp()
{
    var extra_hp = 0;
    return (((50 * (owner.Magic_Power + owner.Geomantic_Power)) / 100) * (owner.max_mp / 100)) + extra_hp;
}
