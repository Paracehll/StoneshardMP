function scr_dungeonReturnConnectors(arg0)
{
    var _activeSize = array_length(arg0.BackupConnector);
    
    for (var h = 0; h < _activeSize; h++)
        array_push(arg0.ActiveConnector, arg0.BackupConnector[h].Clone());
    
    variable_struct_remove(arg0, "BackupConnector");
}
