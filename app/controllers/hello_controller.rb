class HelloController < ApplicationController
  layout "hello"
  http_basic_authenticate_with name: "admin", password: "hoge"

  def initialize
    super
    @header = "Hello page"
    @footer = "copyright SYODA-Tuyano 2025"
    @title = "Authenticate Sample"
  end

  def index
    @msg = "このページはログインすると表示されます。"
  end
end
