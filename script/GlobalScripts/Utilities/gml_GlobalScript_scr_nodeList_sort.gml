function scr_nodeList_sort(arg0, arg1, arg2)
{
    if (arg1 >= arg2)
        exit;
    
    var pivot = scr_partitionNodeList(arg0, arg1, arg2);
    scr_nodeList_sort(arg0, arg1, pivot - 1);
    scr_nodeList_sort(arg0, pivot + 1, arg2);
}
