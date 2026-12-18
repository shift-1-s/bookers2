class BooksController < ApplicationController
  before_action :is_matching_login_user, only: [:edit, :update]
  def index
    @books = Book.all
    @user = Current.user
    @book = Book.new
  end

  def create
    @book = Book.new(book_params)
    @book.user_id = Current.user.id
    @book.save
    redirect_to book_path(@book.id), notice: "Book was created successfully."
  end

  def show
    @book = Book.find(params[:id])
    @user = @book.user
    @books = @user.books
  end

  def edit
    @user = @book.user
  end

  def update
    @book.update(book_params)
    redirect_to book_path(@book), notice: "Book was updated successfully."
  end

  def destroy
    book = Book.find(params[:id])
    book.destroy
    redirect_to books_path
  end

  private
  def book_params
    params.require(:book).permit(:title, :body)
  end

  def is_matching_login_user
    @book = Book.find(params[:id])
    if @book.user != Current.user
      redirect_to books_path
      return
    end
  end

end
