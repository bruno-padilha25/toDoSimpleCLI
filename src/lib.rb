require_relative 'task'
require_relative 'utils'
require_relative 'utils'

class Todo 
  attr_reader :tasks

  def initialize 
    @db = SQLite3::Database.new DB_FILE
    @tasks = load_tasks
  end 

  def add_task(task)
    done_value = task.done ? 1 : 0

    @db.execute(
      'insert into tasks (text, done) 
      values (?, ?)', [task.text, done_value])
  end

  def get_task(id)
    if !@tasks.has_key?(id)
      return false
    end 

    task = @tasks[id]
    puts "#{task['id']} | #{task['text']} | #{task['done']}"
    true
  end

  def list_tasks(mode)
    case mode

    when 'all'
      @tasks.each do |key, value|
        puts "#{key} | #{value['text']} | #{value['done']}"
      end

    when 'undone'
      @tasks.each do |key, value|
        if value['done'] == 0 then puts "#{key} | #{value['text']} | #{value['done']}" end
      end

    when 'done'
      @tasks.each do |key, value|
        if value['done'] == 1 then puts "#{key} | #{value['text']} | #{value['done']}" end
      end

    else 
      return false 
    end
    true
  end

  def done_task(id)
    if !@tasks.has_key?(id)
      return false
    end 
    
    @db.execute 'update tasks set done = 1 where id = ?', id
    true
  end

  def remove_task(id)
    if !@tasks.has_key?(id)
      return false
    end 

    @db.execute 'delete from tasks where id = ?', id
    true 
  end

  def nuke_db()
    if File.exist? 'data.db'
      File.delete 'data.db'
      return true  
    end 
    false
  end

  def help()
    puts 'Comands usage, commands list:'
    puts '- add <TASK_NAME>..., insert a new task (multiples args).'
    puts '- get <TASK_ID>..., select a task using the ID (multiples args).'
    puts '- list <LIST_MODE>, select multiples tasks using a specfiction mode.'
    puts '- done <TASK_ID>..., set a task to done (true) using the ID (multiples args)'
    puts '- rm <TASK_ID>..., delete a task using the ID (multiples args).'
    puts '- nuke, delete the database of tasks.'
    puts '- help, help with the program.'
  end
end