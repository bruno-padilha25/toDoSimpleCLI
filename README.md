# Todo CLI

A simple and fast command-line task manager built with Ruby and SQLite3. No bloat, just a quick way to manage your tasks straight from the terminal.

### Suport

only linux.

### Usage and Build

Use 'bundle install' to install the depedencies.
Depedencies: sqlite3 ~> 2.10

If you have ruby installed, you can use with the ruby intepreter from the file bin/todos.rb direct, recomend to turn the todos.rb into a executable with chmod+x linux command. So you dont need to use ruby command everytime to run the program, recomend to remove the ruby extension (.rb) from bin/todos.rb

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