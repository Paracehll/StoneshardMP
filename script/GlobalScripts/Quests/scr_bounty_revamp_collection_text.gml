function scr_bounty_revamp_collection_text()
{
    var _unique_collected = 0;
    var _unique_total = 0;
    
    for (var _level = 3; _level <= 5; _level++)
    {
        var _progress = gml_Script_scr_bounty_revamp_unique_progress(_level);
        _unique_collected += _progress[0];
        _unique_total += _progress[1];
    }
    
    var _artifact = gml_Script_scr_bounty_revamp_artifact_progress();
    var _unique_count = string(_unique_collected) + "/" + string(_unique_total);
    var _artifact_count = string(_artifact[0]) + "/" + string(_artifact[1]);
    
    if (global.language == 3)
        return "~dp~独一无二~/~收集：" + _unique_count + "\n" + "~y~文物收集~/~：" + _artifact_count;
    
    return "~dp~Unique~/~ collection: " + _unique_count + "\n" + "~y~Artifact collection~/~: " + _artifact_count;
}
