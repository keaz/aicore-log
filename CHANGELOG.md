# Changes

## 0.1.0 (not released yet)

The first version. The module was `std.log` in the standard library before. The levels, the form of a line and the variables of the environment are the same, with these differences:

- A logger is a value. `info("text")` is `info(logger, "text")`, and there is no level for the whole process: `set_level` and `set_json_output` are the fields `level` and `form` of the logger.
- A logger has a destination: a stream, a file or a function of the program.
- A function that writes a log has the effect `time` too, and needs no capability. The function that makes the logger has the capabilities.
- The environment counts only for `env_logger`.
