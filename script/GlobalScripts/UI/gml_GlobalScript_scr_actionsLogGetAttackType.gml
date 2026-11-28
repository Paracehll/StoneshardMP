function scr_actionsLogGetAttackType(arg0, arg1 = false)
{
    if (arg1)
        return scr_actionsLogGetWord("shot");
    else
        return scr_actionsLogGetWord(arg0 ? "counterAttack" : "attack");
}
