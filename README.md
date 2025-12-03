# Redmine Board Message Display Plugin

## Description

This plugin displays the message content of each topic in the board topics list view.

## Features

- Displays the full message content for each topic in the board view
- Messages are shown in an expandable content row below each topic

## Installation

1. Clone or copy this plugin to `plugins/redmine_board_message_display` directory
2. Run the following command to install:
   ```bash
   cd /path/to/redmine
   bundle install
   bundle exec rails db:migrate RAILS_ENV=production
   ```
3. Restart Redmine

## Uninstallation

1. Remove the plugin directory
2. Restart Redmine

## Configuration

No additional configuration is required.

## Usage

Once installed, visit any board in your project. The message content for each topic will be displayed below the topic row in the list view.

## Compatibility

- Redmine 6.0.0 and higher
- Ruby 3.1+
- Rails 7.2+

## License

MIT License

## Author

Your Name
