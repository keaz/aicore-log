# Logs for Liyana

Loggers with levels, as text or JSON. This is a package for the programming language [Liyana](https://github.com/keaz/aicore).

```toml
[dependencies]
log = { git = "https://github.com/keaz/aicore-log", tag = "v0.1.0" }
```

```liyana
import log;

fn connect(logger: Logger, address: String) -> () effects { io, time } {
    info(logger, f"connect to {address}");
    warn(logger, "high latency");
}

fn main() -> Int effects { io, time } capabilities { io, time } {
    let logger = stderr_logger(Info, Json);
    connect(logger, "localhost:5432");
    0
}
```

```text
{"level":"info","msg":"connect to localhost:5432","ts":"2026-01-01T00:00:00Z","trace_id":"unknown"}
{"level":"warn","msg":"high latency","ts":"2026-01-01T00:00:00Z","trace_id":"unknown"}
```

[examples/structured_logging.liy](examples/structured_logging.liy) has several tasks with one logger.

## A logger is a value

There is no global logger. A program makes one and gives it to the functions that write a log.

| Function | Destination |
| --- | --- |
| `stderr_logger(level, form)` | the standard error stream |
| `stdout_logger(level, form)` | the standard output, without keeping lines back |
| `file_logger(file, level, form)` | an open file, such as one of `fs.open_append`. It closes with the last copy of the logger. |
| `env_logger()` | the standard error stream, with the level, the form and the trace id of the environment |
| `logger_to(write, level, form)` | the function `write`, which gets each line with its line end |

- `debug`, `info`, `warn` and `error` write a line, and `log(logger, level, message)` does it for a level that the program computes. A line below the level of the logger goes nowhere.
- `level`, `form` and `trace_id` are fields. A change of a copy does not change the logger: `let mut mine = logger; mine.trace_id = id;`.
- **The function that makes the logger needs the capabilities, and a function that gets one needs none.** It has only the effects `time` and those of the destination. A function without a logger cannot write a log.
- A line that the destination does not take is lost. The program does not get an error.

## Several tasks

Each line goes to its destination in one piece, so lines of several tasks never mix, however long they are. A `write` of your own can run in several tasks at the same time, and has to do the same.

## Form

`Text` is for people: `[2026-01-01T00:00:00Z] WARN high latency`. A line end in the message stays as it is, so a message with text from outside can look like two lines. `Json` is for programs: one line is always one object, whatever the message has.

## Environment

| Variable | Values |
| --- | --- |
| `LIYANA_LOG_LEVEL` | `debug`, `info`, `warn`, `error`, the same in capital letters, or `0` to `3`. Everything else is `info`. |
| `LIYANA_LOG_JSON` | Nothing, `0` or `false` is text. Everything else is JSON. |
| `LIYANA_TRACE_ID` | The `trace_id` of the JSON lines. Without it, this is `unknown`. |

The former names `AIC_LOG_LEVEL`, `AIC_LOG_JSON` and `AIC_TRACE_ID` count when the variable with the present name is not there.

## Types in signatures

`Logger` is the type of loggers for the two streams, and `FileLogger` the one for files. A function that takes every logger has an effect variable:

```liyana
fn started[effect E](logger: LoggerTo[Fn(String) -> () effects { E }]) -> () effects { time, E } {
    info(logger, "started")
}
```

## Work on the package

`./ci.sh` checks the format, the types, the tests, the examples and the memory. `LIYANA=<path> ./ci.sh` uses another compiler.

- The package is written in Liyana. It has no intrinsic function and no C code.
- When it needs something that only the compiler or `std` can give, the general feature gets an issue in the compiler repository.

## License

Apache License 2.0 ([LICENSE-APACHE](LICENSE-APACHE)) or MIT license ([LICENSE-MIT](LICENSE-MIT)), as you choose.
