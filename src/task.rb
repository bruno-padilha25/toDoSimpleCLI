require 'sqlite3'
require_relative 'lib'

class Task 
  attr_reader :text, :id
  attr_accessor :done 

  def initialize(text)
    @text = text
    @done = false
  end
end
