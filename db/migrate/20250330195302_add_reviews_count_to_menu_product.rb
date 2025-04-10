class AddReviewsCountToMenuProduct < ActiveRecord::Migration[8.0]
  def change
    add_column :menu_products, :reviews_count, :integer
  end
end
