function scr_bs_write()
{
    if (!bs_dirty)
        return false;
    
    if (bs_seed == -1)
    {
        bs_dirty = false;
        return false;
    }
    
    var root = ds_map_create();
    var killCopy = ds_map_create();
    ds_map_copy(killCopy, bs_kills);
    ds_map_add_map(root, "kills", killCopy);
    var skillCopy = ds_map_create();
    ds_map_copy(skillCopy, bs_skills);
    ds_map_add_map(root, "skills", skillCopy);
    ds_map_add(root, "version", 1);
    var txt = json_encode(root);
    ds_map_destroy(root);
    var written = 0;
    
    for (var pass = 0; pass < 2; pass++)
    {
        var fh = file_text_open_write(scr_bs_path(bs_seed, pass == 0));
        
        if (fh >= 0)
        {
            file_text_write_string(fh, txt);
            file_text_close(fh);
            written++;
        }
    }
    
    bs_dirty = false;
    bs_save_timer = 0;
    return written > 0;
}
