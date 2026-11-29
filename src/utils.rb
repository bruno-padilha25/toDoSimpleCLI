DB_FILE = "/tmp/.todo_data.db"

require 'sqlite3'

def load_tasks()
  tasks = {}

  db = SQLite3::Database.new(DB_FILE)  
  db.results_as_hash = true
  
  db.execute('select * from tasks').each do |row|
    tasks[row['id']] = row 
  end

  tasks
end

def create_db()
    db = SQLite3::Database.new(DB_FILE)
    db.execute '
    create table if not exists tasks (
      id integer primary key autoincrement,
      text text not null,
      done integer
    )
    '
end