event_inherited();
var _spr_name = sprite_get_name(default_sprite);

if (string_count("_02", _spr_name))
    paramID = "Brynn Guard Sword";

if (paramID != "Brynn Guard Sword")
{
    scr_create_skill_map("Wide_Cut");
    scr_create_skill_map("Dismember");
    scr_create_skill_map("Seize_the_Initiative");
    scr_create_skill_map("Active_Defence");
    scr_create_skill_map("Sudden_Lunge");
    scr_create_skill_map("Dash");
    scr_create_skill_passive(6643);
    scr_create_skill_passive(6646);
    scr_create_skill_passive(6578);
    scr_create_skill_passive(494);
    scr_create_skill_passive(6587);
    scr_create_skill_passive(1642);
}
else
{
    scr_create_skill_map("Cleave");
    scr_create_skill_map("Advance");
    scr_create_skill_map("Raise_Shield");
    scr_create_skill_map("Ram");
    scr_create_skill_map("Seize_the_Initiative");
    scr_create_skill_map("Dash");
    scr_create_skill_passive(6436);
    scr_create_skill_passive(6523);
    scr_create_skill_passive(6578);
    scr_create_skill_passive(494);
    scr_create_skill_passive(6587);
    scr_create_skill_passive(1642);
}
