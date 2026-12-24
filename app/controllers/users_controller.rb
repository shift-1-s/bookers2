class UsersController < ApplicationController
  allow_unauthenticated_access only: [:new, :create] 
  before_action :is_matching_login_user, only: [:edit, :update]

  def new
      @user = User.new
  end

  def show
    @user = User.find(params[:id])
    @books = @user.books
    @book = Book.new
  end

  def index
    @user = Current.user
    @users = User.all
  end

  def create
    @user = User.new(user_params)
    if @user.save
      start_new_session_for @user
      redirect_to user_path(@user), notice: "Welcome! You have signed up successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @user.update(user_params)
      redirect_to user_path(@user), notice: "Your profile was updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def followers
    @user = User.find(params[:id])
    @users = @user.followings
  end

  def followings
    # フォローされている人の一覧
    @user = User.find(params[:id])
    @users = @user.followers
  end

  private
 
  def user_params
    params.require(:user).permit(:name, :email_address, :password, :password_confirmation, :introduction, :profile_image)
  end

  def is_matching_login_user
    @user = User.find(params[:id])
    if @user != Current.user
      redirect_to user_path(Current.user)
    end
  end

end
