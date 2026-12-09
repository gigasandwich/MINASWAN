class MessagesController < ApplicationController
  PER_PAGE = 20

  def index
    total = Message.count
    @pages = [(total / PER_PAGE.to_f).ceil, 1].max
    @page = params[:page].to_i.clamp(1, @pages)

    rows = Message.order(created_at: :desc, id: :desc)
                  .skip((@page - 1) * PER_PAGE)
                  .limit(PER_PAGE)

    @messages = MessageDto.wrap(rows)
    render "giga-messages/index"
  end
end