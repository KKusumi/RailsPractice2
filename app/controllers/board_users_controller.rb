class BoardUsersController < ApplicationController
  before_action :set_board_user

  # GET /board_users or /board_users.json
  def index
    redirect_to "/board_messages"
  end

  # GET /board_users/1 or /board_users/1.json
  def show
  end

  # GET /board_users/new
  def new
    redirect_to "/board_messages"
  end

  # GET /board_users/1/edit
  def edit
    if @current_account.id != @board_user.user_id
      redirect_to "/board_messages"
    end
  end

  # POST /board_users or /board_users.json
  def create
    redirect_to "/board_messages"
  end

  # PATCH/PUT /board_users/1 or /board_users/1.json
  def update
    respond_to do |format|
      if @board_user.update(board_user_params)
        format.html { redirect_to controller: :board_users, action: :show }
        format.json { render :show, status: :ok, location: @board_user }
      else
        format.html { render :index }
        format.json { render json: @board_user.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /board_users/1 or /board_users/1.json
  def destroy
    redirect_to "/board_messages"
  end

  private

  # Use callbacks to share common setup or constraints between actions.
  def set_board_user
    @current_account = authenticated?.user
    @board_user = BoardUser.where(user_id: params[:id].to_i).first
  end

  # Only allow a list of trusted parameters through.
  def board_user_params
    params.require(:board_user).permit(:nickname, :user_id, :memo)
  end
end
