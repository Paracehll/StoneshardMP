event_inherited();
var is_skill_lock = scr_skill_branch_can_study(skills_array);

if (is_skill_lock)
{
    scr_skill_branch_study(skills_array);
    
    with (o_tutorial_controller)
    {
        if (state == 19)
            state++;
    }
}

scr_steam_achivment_teory_and_praxis_check("Theory_&_Praxis_Treatise");
