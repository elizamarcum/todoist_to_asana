require 'bundler/inline'

gemfile do
  source 'https://rubygems.org'
  gem 'csv'
end

# Prepare headers and output array with the fields that are useful
fields_to_keep = %w{CONTENT DESCRIPTION PRIORITY DEADLINE}
headings_to_output = ['Task Name', 'Task Description', 'Todoist Priority', 'Due Date', 'OG Project Name']
all_tasks = []

# For each project CSV:
Dir.glob('Todoist backup */*.csv').each do |filename|
  # - Keep only the 'task' types
  # - Copy over only the fields we care about
  project_name = filename[/^[^\/]*\/(\s?[^\[]+)/, 1].strip
  puts "Project: #{project_name}"
  CSV.foreach(filename, headers: true) do |row|
    type = row['TYPE']
    if type.nil? or type == 'meta'
      # puts "Skipping   #{task['CONTENT']}"
      next
    end

    # puts "         Processing: #{row['CONTENT']}"
    task = []
    fields_to_keep.each do |field|
      task << row[field]
    end
    task << project_name

    # puts "         Output: #{task}"
    all_tasks << task
  end
end

# Save the output to a CSV file
CSV.open('import_to_asana.csv', 'w', headers: headings_to_output, write_headers: true) do |csv|
  all_tasks.each{ |task| csv << task }
end
