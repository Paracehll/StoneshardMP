with (parent)
{
    other.is_parent_broke = can_broke;
    can_broke = false;
}

scr_allturn();
scr_actionsLog("search", [scr_actionsLogGetName(5376), scr_actionsLogGetName(id)]);

if (ghostInside)
    scr_actionsLog("disturbEternalRest", [scr_actionsLogGetName(5376)]);
