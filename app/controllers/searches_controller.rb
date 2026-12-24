class SearchesController < ApplicationController
  def search
    @model=params[:model]
    @content=params[:content]
    @method=params[:method]
    if @model == 'user'
      users = User.search_for(@content, @method)
      @records = Book.where(user_id: users.select(:id))
    else
      @records=Book.search_for(@content,@method)
    end
  end
end
