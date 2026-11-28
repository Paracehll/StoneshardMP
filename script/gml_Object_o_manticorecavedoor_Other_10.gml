if (is_execute)
    exit;

if (!scr_quest_get_started("questManticore"))
{
    scr_random_speech("doorFuneralCave", 100);
    exit;
}

scr_allturn();
is_execute = true;
event_user(5);
