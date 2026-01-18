class HelloController < ApplicationController
  def index
    @msg = "Hello, Index page"
    render "hello/index"
  end

  def other
    @msg = "This is other page?"
    render "hello/index"
  end
end
