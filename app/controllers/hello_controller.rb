class HelloController < ApplicationController
  @@messages = []

  def index
    @msg = "Stream Sample"
    @messages = @@messages
  end

  def create
    content = params[:content]

    if content.present?
      @@messages << content
      respond_to do |format|
        # 暗黙でcreate.turbo_stream.erbが起動される。
        # やっていることは
        # format.turbo_stream { render :create }
        # と同じ
        format.turbo_stream
        format.html { redirect_to "/hello" }
      end
    else
      @messages = @@messages
      render :index, status: :unprocessable_entity
    end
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
