class CommentsController < ApplicationController
  def create
    @post = Post.find(params[:post_id])
    @comment = @post.comments.build(comment_params)

    if @comment.save
      render turbo_stream: turbo_stream.append(
        "comments_list_#{@post.id}", partial: "comments/comment",
                                     locals: { comment: @comment },
      )
    else
      render turbo_stream: trubo_stream.replace(
        "new_comment_form_#{@post.id}", partial: "comments/form",
                                        locals: { post: @post, comment: @comment },
      )
    end
  end

  private

  def comment_params
    params.require(:content).permit(:content)
  end
end
