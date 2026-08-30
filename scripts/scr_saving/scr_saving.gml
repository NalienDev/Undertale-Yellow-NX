#macro OLD_file_exists file_exists
#macro file_exists file_exists_os
#macro OLD_ini_open ini_open
#macro ini_open ini_open_os
#macro OLD_ini_close ini_close
#macro ini_close ini_close_os

global.savedata_mount_refcount = 0;

function switch_ensure_mounted()
{
    if (os_type == os_switch && global.account != -1)
    {
        if (global.savedata_mount_refcount == 0)
        {
            switch_save_data_mount(global.account);
            show_debug_message("Mounted save data.");
        }
        
        global.savedata_mount_refcount += 1;
    }
}

function switch_release_mount()
{
    if (os_type == os_switch)
    {
        global.savedata_mount_refcount -= 1;
        
        if (global.savedata_mount_refcount <= 0)
        {
            global.savedata_mount_refcount = 0;
            var _committed = switch_save_data_commit();
            show_debug_message("Commit result: " + string(_committed));
            switch_save_data_unmount();
            show_debug_message("Unmounted.");
        }
    }
}

function file_exists_os(_filename)
{
    switch_ensure_mounted();
    var _result = OLD_file_exists(_filename);
    switch_release_mount();
    return _result;
}

function ini_open_os(_filename)
{
    switch_ensure_mounted();
    OLD_ini_open(_filename);
}

function ini_close_os()
{
    OLD_ini_close();
    switch_release_mount();
}

function get_current_account()
{
    for (var i = 0; i < switch_accounts_get_accounts(); i++)
    {
        if (switch_accounts_is_user_open(i))
            return i;
    }
    return -1;
}