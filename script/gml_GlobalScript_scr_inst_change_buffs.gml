function scr_inst_change_buffs(arg0)
{
    var targ = target;
    var own = owner;
    instance_destroy();
    scr_effect_create(arg0, 0, targ, targ);
}
