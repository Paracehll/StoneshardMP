function scr_spriteList_sort(arg0, arg1, arg2)
{
    if (arg1 >= arg2)
        exit;
    
    var pivot = scr_partitionSpriteList(arg0, arg1, arg2);
    scr_spriteList_sort(arg0, arg1, pivot - 1);
    scr_spriteList_sort(arg0, pivot + 1, arg2);
}
