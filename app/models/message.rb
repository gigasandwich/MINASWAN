class Message
  class TooLong < StandardError; end

  LIMITS = { from: 30, to: 40, text: 500 }.freeze

  include Mongoid::Document
  include Mongoid::Timestamps

  field :kind, type: String
  field :to, type: String
  field :from, type: String
  field :text, type: String

  LIMITS.each do |name, max|
    define_method("#{name}=") do |value|
      raise TooLong, "#{name} is too long (max #{max} characters)" if value.to_s.length > max

      super(value)
    end
  end

  # def Message.to_dto(messages)
  #   messages.map { |m| m.to_dto }
  # end

  def to_dto(now: Time.current)
    MessageDto.new(self, now: now)
  end
end