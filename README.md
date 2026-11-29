# Yazilim Ruby

Practical Ruby command-line tools built with Ruby's standard library.

## Projects
- `applications/smart_file_manager.rb` — Sort files into categories. Preview is default; `--apply` performs moves.
- `applications/taskmaster.rb` — Local JSON-based task manager.
- `tools/text_analyzer.rb` — Text statistics and frequent words.
- `tools/data_converter.rb` — Convert JSON arrays of objects to CSV and CSV to JSON.

## Requirements
Ruby 3.1+ recommended. No third-party gems required.

## Examples

```bash
ruby --version
ruby applications/smart_file_manager.rb ~/Downloads
ruby applications/smart_file_manager.rb ~/Downloads --apply
ruby applications/taskmaster.rb add "Finish Ruby project"
ruby applications/taskmaster.rb list
ruby applications/taskmaster.rb done 1
ruby tools/text_analyzer.rb README.md
ruby tools/data_converter.rb json-to-csv examples/sample.json sample.csv
ruby tools/data_converter.rb csv-to-json sample.csv sample.json
ruby -Itest test/test_tools.rb
```

Smart File Manager only previews by default, skips folders and unknown extensions, and never overwrites an existing destination. TaskMaster stores data locally at `~/.yazilim_ruby_tasks.json`. No tool uploads data or contacts a server.

## Developer
Muhammed Emin İnalkaç — BlackCode Tech

*Learn. Code. Create.*
