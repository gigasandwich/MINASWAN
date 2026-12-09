class MessageDto
  ANONYMOUS = "~anonymous".freeze

  attr_reader :id, :kind, :from, :to, :text, :created_at, :minutes_ago

  def initialize(message, now: Time.current)
    @id = message.id.to_s
    @kind = message.kind
    @from = message.from.presence || ANONYMOUS
    @to = message.to.presence || ""
    @text = message.text
    @created_at = message.created_at
    @minutes_ago = compute_minutes_ago(message.created_at, now)
  end

  # Giga-sensei said that this is better than Message.toDto because the model doesn't need to know a DTO exists 
  # TODO: ik
  def self.wrap(messages, now: Time.current)
    messages.map { |m| new(m, now: now) }
  end

  def ago_label
    return "unknown" if minutes_ago.nil?

    case minutes_ago
    when 0          then "just now"
    when 1          then "1 minute ago"
    when 2..59      then "#{minutes_ago} minutes ago"
    when 60..1439   then "#{minutes_ago / 60} hours ago"
    else                 "#{minutes_ago / 1440} days ago"
    end
  end

  private

  def compute_minutes_ago(time, now)
    return nil if time.nil?
    ((now - time) / 60).floor.clamp(0, nil)
  end
end
