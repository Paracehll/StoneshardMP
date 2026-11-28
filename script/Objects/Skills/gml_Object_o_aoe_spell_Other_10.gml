if (target.object_index != o_skill_aoe_zone && target.object_index != o_attacked_target)
{
    var dmg = scr_skill_damage();
    damage = dmg;
    
    if (dmg > 0)
        is_hit = true;
}
