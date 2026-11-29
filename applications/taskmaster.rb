#!/usr/bin/env ruby
# frozen_string_literal: true
require "json"
require "time"

DATA_FILE = File.join(Dir.home, ".yazilim_ruby_tasks.json")

def load_tasks
  return [] unless File.exist?(DATA_FILE)
  JSON.parse(File.read(DATA_FILE))
rescue JSON::ParserError
  warn "Task data file is invalid JSON: #{DATA_FILE}"
  exit 1
end

def save_tasks(tasks)
  File.write(DATA_FILE, JSON.pretty_generate(tasks))
end

command = ARGV.shift
tasks = load_tasks

case command
when "add"
  title = ARGV.join(" ").strip
  abort 'Usage: ruby taskmaster.rb add "Task title"' if title.empty?
  id = (tasks.map { |task| task["id"] }.max || 0) + 1
  tasks << { "id" => id, "title" => title, "done" => false, "created_at" => Time.now.iso8601 }
  save_tasks(tasks)
  puts "Added ##{id}: #{title}"
when "list"
  puts(tasks.empty? ? "No tasks yet." : tasks.map { |t| "[#{t['done'] ? 'x' : ' '}] ##{t['id']} #{t['title']}" })
when "done"
  id = ARGV.first.to_i
  task = tasks.find { |item| item["id"] == id }
  abort "Task ##{id} not found." unless task
  task["done"] = true
  save_tasks(tasks)
  puts "Completed ##{id}: #{task['title']}"
when "remove"
  id = ARGV.first.to_i
  remaining = tasks.reject { |item| item["id"] == id }
  abort "Task ##{id} not found." if remaining.length == tasks.length
  save_tasks(remaining)
  puts "Removed task ##{id}."
else
  puts <<~HELP
    TaskMaster — local task manager
    ruby taskmaster.rb add "Task title"
    ruby taskmaster.rb list
    ruby taskmaster.rb done ID
    ruby taskmaster.rb remove ID
  HELP
end
