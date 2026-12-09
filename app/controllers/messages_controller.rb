class MessagesController < ApplicationController
  PER_PAGE = 20

  def index
    @message = Message.new(kind: "thanks", to: "Matz")
    return render("giga-messages/index") unless turbo_frame_request?

    total = Message.count
    @pages = [(total / PER_PAGE.to_f).ceil, 1].max
    @page = params[:page].to_i.clamp(1, @pages)

    rows = Message.order(created_at: :desc, id: :desc)
                  .skip((@page - 1) * PER_PAGE)
                  .limit(PER_PAGE)

    @messages = MessageDto.wrap(rows)
    render "giga-messages/notes"
  end

  def create
    @message = Message.new(message_params)

    if @message.save
      redirect_to messages_path, status: :see_other
    else
      render "giga-messages/index", status: :unprocessable_entity
    end
  rescue Message::TooLong => e
    @message = Message.new(kind: "thanks", to: "Matz")
    @error = e.message
    render "giga-messages/index", status: :unprocessable_entity
  end

  private

  def message_params
    params.expect(message: [:kind, :to, :from, :text])
  end
end