function scr_dungeonBacupConnectors(arg0)
{
    arg0.BackupConnector = [];
    var _activeSize = array_length(arg0.ActiveConnector);
    
    for (var h = 0; h < _activeSize; h++)
        array_push(arg0.BackupConnector, arg0.ActiveConnector[h].Clone());
}
