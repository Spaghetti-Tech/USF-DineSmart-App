class AddRestaurantNameToMenuProducts < ActiveRecord::Migration[8.0]
  def change
    add_column :menu_products, :restaurant_name, :string
  end
end
