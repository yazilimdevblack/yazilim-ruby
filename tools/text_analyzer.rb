#!/usr/bin/env ruby
# frozen_string_literal: true

unless ARGV.length == 1 && File.file?(ARGV[0])
  warn "Usage: ruby text_analyzer.rb FILE"
  exit 1
end

content = File.read(ARGV[0], encoding: "UTF-8")
words = content.scan(/[[:alnum:]_'-]+/).map(&:downcase)
puts "Text Analyzer: #{ARGV[0]}"
puts "Lines: #{content.lines.count}"
puts "Characters: #{content.length}"
puts "Characters (without whitespace): #{content.gsub(/\s+/, '').length}"
puts "Words: #{words.length}"
puts "Unique words: #{words.uniq.length}"
puts "\\nTop 10 words:"
words.tally.sort_by { |word, count| [-count, word] }.first(10).each do |word, count|
  puts format("%-20s %d", word, count)
end
