class RenamePostIdToBookIdInFavorites < ActiveRecord::Migration[8.1]
  def change
    rename_column :favorites, :post_id, :book_id
  end
end
