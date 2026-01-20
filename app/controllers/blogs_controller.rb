class BlogsController < ApplicationController
  before_action :set_post, only: [:show]
  layout "post"

  def index
    @posts = Post.all.order(created_at: :desc)
  end

  def show
    # build: commentsで関連づけられるCommentの新規インスタンスを作成するもの
    @comment = @post.comments.build
    @comments = @post.comments.order(created_at: :desc)
  end

  def new
    @post = Post.new
  end

  def create
    @post = Post.new(post_params)
    if @post.save
      redirect_to @post, notice: "新しい投稿を行いました。"
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def set_post
    @post = Post.find(params[:id])
  end

  def post_params
    params.require(:post).permit(:title, :content)
  end
end
