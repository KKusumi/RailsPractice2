class HelloController < ApplicationController
  def index
    @msg = "初期コンテンツ"
    @content = "これは初期のコンテンツです。"
  end

  def refresh
    @msg = "更新されたコンテンツ"
    @content = "これは更新されたコンテンツです！"
    render :index if turbo_frame_request?
  end

  def other
    @msg = "This is other page?"
    render "hello/index"
  end
end
