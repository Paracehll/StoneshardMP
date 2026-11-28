event_inherited();
var _spr_name = sprite_get_name(default_sprite);

if (string_count("_03", _spr_name))
    paramID = "Village Guard Sword";

if (paramID != "Village Guard Sword")
{
    scr_create_skill_map("Piercing_Lunge");
    scr_create_skill_map("Nail_Down");
    scr_create_skill_map("Seize_the_Initiative");
    scr_create_skill_passive(6624);
    scr_create_skill_passive(6621);
    scr_create_skill_passive(494);
}
else
{
    scr_create_skill_map("Cleave");
    scr_create_skill_map("Raise_Shield");
    scr_create_skill_map("Ram");
    scr_create_skill_passive(6436);
    scr_create_skill_passive(6523);
    scr_create_skill_passive(494);
}
