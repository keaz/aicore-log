# Changes

## Not released yet

- The files of the package have the names of Liyana, the new name of the language: `.liy` and `liyana.toml`. A program with the former names can use the package too, with Liyana 0.3.0 or newer.
- `env_logger` reads `LIYANA_LOG_LEVEL`, `LIYANA_LOG_JSON` and `LIYANA_TRACE_ID`. The names with `AIC_` still work.

## 0.1.0 (2026-12-26)

The first version. The module was `std.log` in the standard library before. The levels, the form of a line and the variables of the environment are the same, with these differences:

- A logger is a value. `info("text")` is `info(logger, "text")`, and there is no level for the whole process: `set_level` and `set_json_output` are the fields `level` and `form` of the logger.
- A logger has a destination: a stream, a file or a function of the program.
- A function that writes a log has the effect `time` too, and needs no capability. The function that makes the logger has the capabilities.
- The environment counts only for `env_logger`.
