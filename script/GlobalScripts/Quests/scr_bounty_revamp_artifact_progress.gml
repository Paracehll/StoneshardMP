function scr_bounty_revamp_artifact_progress()
{
    var _pool = gml_Script_scr_bounty_revamp_artifact_pool();
    var _total = array_length(_pool[0]);
    return [_total - array_length(_pool[1]), _total];
}
