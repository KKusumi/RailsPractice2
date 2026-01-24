class BoardMessagesController < ApplicationController
  before_action :set_board_message

  # GET /board_messages or /board_messages.json
  def index
    @board_messages = BoardMessage.page(params[:page]).order("created_at DESC")
    @board_message = BoardMessage.new
    @board_message.board_user_id = @board_user.id
  end

  # GET /board_messages/1 or /board_messages/1.json
  def show
    redirect_to "/board_messages"
  end

  # GET /board_messages/new
  def new
    redirect_to "/board_messages"
  end

  # GET /board_messages/1/edit
  def edit
    redirect_to "/board_messages"
  end

  # POST /board_messages or /board_messages.json
  def create
    @board_message = BoardMessage.new(board_message_params)
    @board_message.board_user_id = @board_user.id

    respond_to do |format|
      if @board_message.save
        format.html { redirect_to "/board_messages" }
        format.json { render :show, status: :created, location: @board_message }
      else
        format.html { render :index }
        format.json { render json: @board_message.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /board_messages/1 or /board_messages/1.json
  def update
    redirect_to "/board_messages"
  end

  # DELETE /board_messages/1 or /board_messages/1.json
  def destroy
    redirect_to "/board_messages"
  end

  private

  # Use callbacks to share common setup or constraints between actions.
  def set_board_message
    @current_account = authenticated?.user
    puts "current_account id: #{@current_account.id}"

    @board_user = BoardUser.where(user_id: @current_account.id.to_i).first
    if @board_user == nil
      user = BoardUser.new
      user.user_id = @current_account.id
      user.nickname = "<<no name>>"
      user.save
      @board_user = user
    end
  end

  # Only allow a list of trusted parameters through.
  def board_message_params
    params.require(:board_message).permit(:content)
  end
end
