class AddAverageRatingToMenuProducts < ActiveRecord::Migration[8.0]
  def change
    add_column :menu_products, :average_rating, :decimal
  end
end
