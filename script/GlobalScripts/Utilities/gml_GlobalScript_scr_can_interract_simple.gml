function scr_can_interract_simple()
{
    with (o_player)
        return scr_can_interract_double(other.id, 1, 1);
}
