This is a quick Ruby script to convert many Todoist projects (via. download of Todoist backups) into a single CSV to import into Asana.

# Usage

1. Download your Todoist backup (Todoist Preferences -> Backups)
2. Unzip your Todoist backup into this folder
    * The script assumes that your Todoist files are in a folder that starts with `Todoist backup`, such as the example folder in this repo.
3. Run `ruby prepare_todoist_backup_for_asana.rb`
4. Upload `import_to_asana.csv` to Asana
