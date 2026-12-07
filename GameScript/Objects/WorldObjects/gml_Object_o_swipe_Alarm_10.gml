with (owner)
{
    if (object_index == o_vampire_archont_beast)
        scr_skill_set_animation(7738, "slash");
    
    if (object_index == o_proselyte_bloodhunter)
        scr_skill_set_animation(3861, "slash");
    else
        scr_guiAnimation_ext(x, y, 1765, 1, 1, 0, 16777215, 0);
}
