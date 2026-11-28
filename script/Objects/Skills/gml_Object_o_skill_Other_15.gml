if (!instance_exists(owner))
    exit;

if (!is_fumble)
{
    var _caster_name = scr_actionsLogGetName(owner);
    var _target_name = scr_actionsLogGetName(target);
    var _spell_name = scr_actionsLogGetName(id);
    
    if (class == "spell")
    {
        if (pointed == "Target Object" || pointed == "Target Ally")
        {
            if (is_crit)
                scr_actionsLog("castSpellTargetMiracle", [_caster_name, _spell_name, _target_name]);
            else
                scr_actionsLog("castSpellTarget", [_caster_name, _spell_name, _target_name]);
        }
        else if (is_crit)
        {
            scr_actionsLog("castSpellMiracle", [_caster_name, _spell_name]);
        }
        else
        {
            scr_actionsLog("castSpell", [_caster_name, _spell_name]);
        }
        
        if (is_noise)
        {
            with (o_player)
                scr_noise_produce(scr_noise_spell_cast(), grid_x, grid_y);
        }
    }
    else if (pointed == "Target Object" || pointed == "Target Ally")
    {
        scr_actionsLog("useSkillTarget", [_caster_name, _spell_name, _target_name]);
    }
    else
    {
        scr_actionsLog("useSkill", [_caster_name, _spell_name]);
    }
}

is_fumble = false;
is_crit = false;
target = -4;
