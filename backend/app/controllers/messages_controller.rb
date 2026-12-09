class MessagesController < ApplicationController
  def index
    messages = Message.all
    @messages = messages
    render "giga-messages/index"
  end
end