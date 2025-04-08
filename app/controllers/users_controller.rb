class UsersController < ApplicationController
  before_action :set_user, only: %i[ show update destroy avatar ]

  # GET /users
  def index
    @users = User.all

    render_success("Data found", { users: @users.as_json })
  end

  # GET /users/1
  def show
    render_success("Data found", { user: @user })
  end

  # POST /users
  def create
    @user = User.new(user_params)

    if @user.save
      render_success("Data found", { user: @user }, :created)
    else
      render_error(@user.errors.full_messages)
    end
  end

  # PATCH/PUT /users/1
  def update
    if @user.update(user_params)
      render_success("Successfully update user", { user: @user })
    else
      render_error(@user.errors.full_messages)
    end
  end

  # DELETE /users/1
  def destroy
    @user.destroy!
    render_success("Successfully delete user", { user: @user })
  end

  def avatar
    @user.avatar.attach(user_params[:avatar])
    render_success("Successfully attach avatar", { user: @user })
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_user
      @user = User.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def user_params
      params.permit(:email, :name, :password, :avatar)
    end
end
