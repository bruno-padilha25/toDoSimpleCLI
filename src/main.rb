#!/usr/bin/env ruby

require_relative 'task'
require_relative 'lib'
require_relative 'utils'

def main()
  create_db
  todo = Todo.new 

  if ARGV.size < 1 
    puts 'Invalid command, usage <COMMAND_NAME>.' 
    puts 'use \'help\' for more.'
    return
  end

  cmd = ARGV[0] 
  case cmd 
  
  when 'add'
    if ARGV.length < 2 
      puts 'Invalid argument, usage <TASK_NAME>...'
      puts 'use command \'help\' for more.'
      return
    end 

    ARGV[1..].each do |arg|
      task = Task.new "#{arg}"
      todo.add_task(task)
    end
  
  when 'get'
    if ARGV.length < 2
      puts 'Invalid argument, usage <TASK_ID>...'
      puts 'use command \'help\' for more.'
      return
    end

    ARGV[1..].each do |arg|
      if !todo.get_task(arg.to_i)
        puts "Theres no task with the ID: #{arg}."
      end
    end
   
  when 'list'
    if ARGV.length < 2 
      puts 'Invalid argument, usage <LIST_MODE>.'
      puts 'use command \'help\' for more.'
      return
    end

    if !todo.list_tasks(ARGV[1]) 
      puts 'Invalid list mode.'
      puts 'use command \'help\' for more.' 
    end

  when 'done'
    if ARGV.length < 2
      puts 'Invalid arguments, usage <TASK_ID>...'
      puts 'use command \'help\' for more.'
      return
    end

    ARGV[1..].each do |arg|
      if !todo.done_task(arg.to_i)
        puts "Theres no task with the ID: #{arg}."
      end
    end

  when 'rm'
    if ARGV.length < 2
      puts 'Invalid arguments, usage <TASK_ID>...'
      puts 'use command \'help\' for more.'
      return
    end

    ARGV[1..].each do |arg|
      if !todo.remove_task(arg.to_i)
        puts "Theres no task with the ID: #{arg}."
      end
    end
  when 'nuke'
    puts 'Enter [Y or Yes] if want to delete the CLI database.'
    puts 'Otherwise enter anything to abort:'
    input = $stdin.gets.chomp.downcase
    if input == 'y' or input == 'yes'
      if !todo.nuke_db
        puts 'Failed to nuke the database file.' 
      end
      return
    end
    puts 'Aborted.'

  when 'help'
    todo.help()
  else 
    puts 'Invalid command, use \'help\' for more.'
  end
end

main()