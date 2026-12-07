if (!instance_exists(owner))
    exit;

var hit = 0;
category = "weapon";

if (target.object_index != o_skill_aoe_zone)
{
    var _mp_regen = (-5 + owner.WIL) / 100;
    
    with (main_owner)
        hit = scr_skill_attack("2hsword");
    
    var count = 0;
    
    if (object_is_ancestor(target.object_index, o_unit))
    {
        if (target.is_take_stagged)
            scr_restore_mp(owner, _mp_regen * owner.max_mp, scr_actionsLogGetNameSkill(id));
        
        count++;
    }
    
    if (main_owner.attack_result != "miss")
    {
        if (is_player(main_owner))
        {
            if (count)
                scr_skill_category_change_KD(5817, 1);
        }
        else if (count)
        {
            scr_skill_category_change_KD_enemy(main_owner, -1, "2hsword");
        }
    }
    
    scr_skill_create_impact(target.x, target.y);
}
