function Curse_of_Gorelust()
{
    if (argument_count == 0)
    {
        scr_curse_add_value("CRT", 10);
        scr_curse_add_value("max_hp", -0.2 * o_player.max_hp);
    }
}
