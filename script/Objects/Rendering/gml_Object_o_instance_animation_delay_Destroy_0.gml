if (is_method(completion_callback) || (is_numeric(completion_callback) && script_exists(completion_callback)))
    completion_callback();
