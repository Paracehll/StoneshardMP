event_inherited();

if (teleport_delayed_via_cutscene)
{
    if (!self.__check_for_cutscene_blocker())
    {
        teleport_delayed_via_cutscene = false;
        event_user(3);
    }
}

depth = -y + 20;
