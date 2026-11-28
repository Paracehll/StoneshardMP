if (!global.globalMapInit && instance_number(o_globalmap_structure) == 0 && validForest)
{
    global.globalMapInit = true;
    event_user(1);
}
