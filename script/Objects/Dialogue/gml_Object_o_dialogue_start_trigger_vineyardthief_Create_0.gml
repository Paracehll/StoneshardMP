event_inherited();
dialog_id = "mannshire_vineyard_thief";
target = 1649;

if (!scr_quest_get_active("VineryThief") || scr_quest_get_progress("VineryThief", "VineryThief_FindThief"))
{
    instance_destroy();
    exit;
}
