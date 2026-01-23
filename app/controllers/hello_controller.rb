class HelloController < ApplicationController
  layout "hello"
  before_action :authenticate

  USERS = {
    "admin" => "hoge",
    "taro" => "yamada",
    "hanako" => "flower",
    "sachiko" => "sakura",
  }

  def initialize
    super
    @header = "Hello page"
    @footer = "copyright SYODA-Tuyano 2025."
    @title = "Authenticate Sample"
  end

  def index
    @msg = "このページはログインすると表示されます。"
  end

  private

  def authenticate
    authenticate_or_request_with_http_basic do |username, password|
      USERS[username] == password
    end
  end
end
