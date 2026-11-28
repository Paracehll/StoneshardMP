function scr_attack_result_is_melee()
{
    return attack_result != "miss" && attack_result != "block" && attack_result != "shoot" && attack_result != "throw" && attack_result != "fumbleBlock" && attack_result != "critBlock";
}
