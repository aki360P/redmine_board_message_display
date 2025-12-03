module RedmineBoardMessageDisplay
  class ViewHook < Redmine::Hook::ViewListener
    # Override the board show view to display message content
    def view_boards_show_table_content(context)
      board = context[:board]
      topics = context[:topics]
      
      unless topics.blank?
        out = ''
        out += '<tbody>'
        topics.each do |topic|
          # Original topic row
          out += render_topic_row(topic, context)
          
          # Add message content row
          out += render_message_content_row(topic, context)
        end
        out += '</tbody>'
        
        return out
      end
    end
    
    private
    
    def render_topic_row(topic, context)
      controller = context[:controller]
      out = ''
      out += "<tr id=\"message-#{topic.id}\" class=\"message #{topic.sticky? ? 'sticky' : ''} #{topic.locked? ? 'locked' : ''}\">"
      out += '  <td class="subject">'
      out += '    <span class="' + ('icon' if topic.sticky? || topic.locked?).to_s + '">'
      out += controller.sprite_icon("arrow-right") if topic.sticky?
      out += controller.sprite_icon("lock") if topic.locked?
      out += controller.link_to(topic.subject, controller.board_message_path(context[:board], topic))
      out += '    </span>'
      out += '  </td>'
      out += '  <td class="author">' + controller.link_to_user(topic.author) + '</td>'
      out += '  <td class="created_on">' + controller.format_time(topic.created_on) + '</td>'
      out += '  <td class="reply-count">' + topic.replies_count.to_s + '</td>'
      out += '  <td class="last_message">'
      if topic.last_reply
        out += controller.authoring(topic.last_reply.created_on, topic.last_reply.author) + '<br />'
        out += controller.link_to_message(topic.last_reply)
      end
      out += '  </td>'
      out += '</tr>'
      
      return out.html_safe
    end
    
    def render_message_content_row(topic, context)
      out = ''
      out += "<tr class=\"message-content message-content-#{topic.id}\">"
      out += '  <td colspan="5">'
      out += '    <div class="message-body">'
      out += "      <strong>#{context[:controller].h(topic.subject)}</strong><br />"
      out += "      #{context[:controller].textilize(topic.content)}"
      out += '    </div>'
      out += '  </td>'
      out += '</tr>'
      
      return out.html_safe
    end
  end
end
