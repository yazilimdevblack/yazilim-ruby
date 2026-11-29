#!/usr/bin/env ruby
# frozen_string_literal: true
require "fileutils"

CATEGORIES = {
  "Images" => %w[.png .jpg .jpeg .gif .bmp .webp .svg],
  "Documents" => %w[.pdf .doc .docx .txt .md .rtf .odt],
  "Spreadsheets" => %w[.csv .xls .xlsx .ods],
  "Videos" => %w[.mp4 .mov .avi .mkv .webm],
  "Audio" => %w[.mp3 .wav .ogg .m4a .flac],
  "Archives" => %w[.zip .tar .gz .7z .rar],
  "Code" => %w[.rb .py .js .ts .html .css .java .c .cpp .cs .json .yml .yaml]
}.freeze

def category_for(path)
  ext = File.extname(path).downcase
  CATEGORIES.find { |_name, extensions| extensions.include?(ext) }&.first || "Other"
end

def main
  apply = ARGV.delete("--apply")
  folder = ARGV.shift
  unless folder && ARGV.empty? && Dir.exist?(folder)
    warn "Usage: ruby smart_file_manager.rb FOLDER [--apply]"
    exit 1
  end

  folder = File.expand_path(folder)
  entries = Dir.children(folder).select { |name| File.file?(File.join(folder, name)) }
  if entries.empty?
    puts "No files found."
    return
  end

  puts(apply ? "Applying organization..." : "PREVIEW ONLY — no files will be moved.")
  count = 0
  entries.each do |name|
    destination_dir = File.join(folder, category_for(name))
    destination = File.join(destination_dir, name)
    if File.exist?(destination)
      puts "SKIP (destination exists): #{name}"
      next
    end
    puts "#{apply ? 'MOVE' : 'WOULD MOVE'}: #{name} -> #{File.basename(destination_dir)}/"
    if apply
      FileUtils.mkdir_p(destination_dir)
      FileUtils.mv(File.join(folder, name), destination)
    end
    count += 1
  end
  puts "#{apply ? 'Moved' : 'Planned'} #{count} file(s)."
  puts "Run again with --apply to make changes." unless apply
end

main if $PROGRAM_NAME == __FILE__
