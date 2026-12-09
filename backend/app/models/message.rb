class Message
  include Mongoid::Document
  include Mongoid::Timestamps

  field :kind, type: String
  field :to, type: String
  field :from, type: String
  field :text, type: String

  # def Message.to_dto(messages)
  #   messages.map { |m| m.to_dto }
  # end

  def to_dto(now: Time.current)
    MessageDto.new(self, now: now)
  end
end