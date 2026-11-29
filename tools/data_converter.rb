#!/usr/bin/env ruby
# frozen_string_literal: true
require "json"
require "csv"

command, input, output = ARGV
unless %w[json-to-csv csv-to-json].include?(command) && input && output && File.file?(input)
  warn "Usage: ruby data_converter.rb json-to-csv INPUT.json OUTPUT.csv"
  warn "   or: ruby data_converter.rb csv-to-json INPUT.csv OUTPUT.json"
  exit 1
end
if File.exist?(output)
  warn "Refusing to overwrite existing output: #{output}"
  exit 1
end

begin
  if command == "json-to-csv"
    records = JSON.parse(File.read(input, encoding: "UTF-8"))
    abort "JSON must contain an array of objects." unless records.is_a?(Array) && records.all? { |row| row.is_a?(Hash) }
    headers = records.flat_map(&:keys).uniq
    CSV.open(output, "w", write_headers: true, headers: headers) do |csv|
      records.each { |row| csv << headers.map { |header| row[header] } }
    end
  else
    records = CSV.read(input, headers: true, encoding: "UTF-8").map(&:to_h)
    File.write(output, JSON.pretty_generate(records))
  end
  puts "Created #{output}"
rescue JSON::ParserError, CSV::MalformedCSVError, EncodingError => error
  warn "Conversion failed: #{error.message}"
  exit 1
end
