if (!instance_exists(owner))
    exit;

category = "weapon";
var hit = 0;

if (target.object_index != o_skill_aoe_zone && target.object_index != o_attacked_target)
{
    with (owner)
    {
        hit = scr_skill_attack("sword");
        
        with (other.target)
            diss += 100;
        
        scr_hit_deformation(other.target, 5660);
        scr_atr_calc(id);
    }
    
    scr_skill_create_impact(target.x, target.y);
}
