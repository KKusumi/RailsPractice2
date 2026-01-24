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
    # authenticated?で、ログインしていればそのSessionインスタンスが得られ、していなければnilが返される
    if authenticated?
      @msg = "ログインしています。"
    else
      @msg = "このページはログイン不要です。"
    end
  end

  def other
    @msg = "このページはログイン必須です。"
    render "hello/index"
  end
end
