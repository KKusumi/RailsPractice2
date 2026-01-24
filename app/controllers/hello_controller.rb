class HelloController < ApplicationController
  layout "hello"
  allow_unauthenticated_access onl: [:index]

  def initialize
    super
    @header = "Hello page"
    @footer = "copyright SYODA-Tuyano 2025."
    @title = "Authenticate Sample"
  end

  def index
    @msg = "Messageの表示"
    @messages = Message.paginate page: params[:page], per_page: 3
  end

  def other
    @msg = "このページはログイン必須です。"
    render "hello/index"
  end
end
