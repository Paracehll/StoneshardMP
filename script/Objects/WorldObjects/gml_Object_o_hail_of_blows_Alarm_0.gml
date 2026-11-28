if (!instance_exists(owner))
{
    instance_destroy();
    exit;
}

with (owner)
    scr_atr_calc(id);

if (turns_left && instance_exists(target))
{
    var _manasteal = 15 + (2 * owner.WIL);
    var _daze = 40 + owner.STR + owner.PRC;
    var _wd = -(30 - owner.AGL);
    var _stagger = 40 + (2 * owner.STR);
    
    with (owner)
    {
        Weapon_Damage += _wd;
        Knockback_Chance = -100;
        Stagger_Chance += _stagger;
        Hit_Chance -= 5;
        
        if (other.turns_left == 2)
        {
            Manasteal += _manasteal;
            Knockback_Chance = -100;
        }
        else
        {
            Daze_Chance += _daze;
        }
        
        other.hit += scr_skill_attack("2hStaff");
        scr_audio_play_at(1206);
        scr_skill_hit(choose(960, 961));
    }
    
    scr_skill_set_alarm(0, 13, id, 1, owner);
}
else
{
    if (hit == 2 && instance_exists(owner) && instance_exists(target))
    {
        var _kc = 40 + owner.STR + owner.AGL;
        var _wd = -(30 - owner.AGL);
        var _stagger = 40 + (2 * owner.STR);
        
        with (owner)
        {
            Knockback_Chance += _kc;
            Weapon_Damage += _wd;
            Stagger_Chance += _stagger;
            scr_skill_attack();
            scr_skill_hit(959);
        }
    }
    
    instance_destroy();
}

turns_left--;
