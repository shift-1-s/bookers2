class BookCommentsController < ApplicationController

  def create
    book = Book.find(params[:book_id])
    comment = Current.user.book_comments.new(book_comment_params)
    comment.book_id = book.id
    comment.save
    redirect_to book_path(book)
  end

  def destroy
    @book_comment = BookComment.find(params[:id])
    if @book_comment.user == Current.user
      @book_comment.destroy
      redirect_back fallback_location: book_path(params[:book_id])
    else
    redirect_back fallback_location: book_path(params[:book_id])
    end
  end

  private

  def book_comment_params
    params.require(:book_comment).permit(:comment)
  end
end
