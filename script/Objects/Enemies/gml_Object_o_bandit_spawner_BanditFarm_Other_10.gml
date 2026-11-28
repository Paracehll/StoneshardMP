if (scr_chance_value(95))
{
    with (scr_enemy_create(x, y, scr_ambush_bandit_pool()))
    {
        scr_locationRoomEntityGenerateTag(id, "quest");
        image_xscale = other.image_xscale;
    }
}
