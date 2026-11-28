function scr_runic_boulder_get_hp()
{
    var extra_hp = 0;
    return ((30 * (owner.Magic_Power + owner.Geomantic_Power)) / 100) + extra_hp;
}
