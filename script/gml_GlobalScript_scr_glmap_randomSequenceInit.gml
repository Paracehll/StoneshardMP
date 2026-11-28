function scr_glmap_randomSequenceInit()
{
    __dsDebuggerListClear(global.globalmapRandomSequenceList);
    
    repeat (10)
        ds_list_add(global.globalmapRandomSequenceList, irandom(1000000));
}
