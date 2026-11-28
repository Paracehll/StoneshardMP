function scr_skill_conditions()
{
    return image_index == 0 && (check_condition == -1 || check_condition(target));
}
