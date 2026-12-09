class Message
  include Mongoid::Document
  include Mongoid::Timestamps

  field :kind, type: String
  field :to, type: String
  field :from, type: String
  field :text, type: String
end