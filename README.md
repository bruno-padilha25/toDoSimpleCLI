# Todo CLI

A simple and fast command-line task manager built with Ruby and SQLite3. No bloat, just a quick way to manage your tasks straight from the terminal.

### Suport

only linux.

### Usage

Use it direct with ruby intrepeter in the 'main.rb' file,
make 'main.rb' file into executable with chmod+x, and run or
use tebako to transform into a executable.

## Command Usage

```bash
todo <command> [arguments...]
```

### Command list:

| `add` | `<task>...` | Add one or more tasks | `todo add "Buy coffee" "Read docs"` |
| `list` | `<mode>` | List tasks (`all`, `done`, or `undone`) | `todo list undone` |
| `get` | `<id>...` | Show details for specific task IDs | `todo get 1 2` |
| `done` | `<id>...` | Mark one or more tasks as completed | `todo done 1 3` |
| `rm` | `<id>...` | Delete tasks by ID | `todo rm 2` |
| `nuke` | *none* | Wipe the entire database (asks for confirmation) | `todo nuke` |
| `help` | *none* | Show the help menu | `todo help` |

## License 
MIT