require File.expand_path('../lib/redmine_board_message_display/view_hook', __FILE__)

Redmine::Plugin.register :redmine_board_message_display do
  name 'Redmine Board Message Display plugin'
  author 'Your Name'
  description 'A plugin to display message content in the board topic list'
  requires_redmine :version_or_higher => '6.0'
  version '1.1.0'
  url 'https://example.com/redmine_board_message_display'
  author_url 'https://example.com'
end
