// Single-player input that listens to every connected gamepad. On Switch the
// handheld controls and external controllers use different device slots, so
// polling only slot 0 ignores external controllers.

function gamepad_any_is_connected()
{
    var count = gamepad_get_device_count();
    
    for (var i = 0; i < count; i++)
    {
        if (gamepad_is_connected(i))
            return true;
    }
    
    return false;
}

function gamepad_any_button_check(arg0)
{
    var count = gamepad_get_device_count();
    
    for (var i = 0; i < count; i++)
    {
        if (gamepad_button_check(i, arg0))
            return true;
    }
    
    return false;
}

function gamepad_any_button_check_pressed(arg0)
{
    var count = gamepad_get_device_count();
    
    for (var i = 0; i < count; i++)
    {
        if (gamepad_button_check_pressed(i, arg0))
            return true;
    }
    
    return false;
}

function gamepad_any_button_check_released(arg0)
{
    var count = gamepad_get_device_count();
    
    for (var i = 0; i < count; i++)
    {
        if (gamepad_button_check_released(i, arg0))
            return true;
    }
    
    return false;
}

// Returns the value of whichever pad is pushing the axis furthest
function gamepad_any_axis_value(arg0)
{
    var count = gamepad_get_device_count();
    var result = 0;
    
    for (var i = 0; i < count; i++)
    {
        var value = gamepad_axis_value(i, arg0);
        
        if (abs(value) > abs(result))
            result = value;
    }
    
    return result;
}

function gamepad_any_set_axis_deadzone(arg0)
{
    var count = gamepad_get_device_count();
    
    for (var i = 0; i < count; i++)
        gamepad_set_axis_deadzone(i, arg0);
}
