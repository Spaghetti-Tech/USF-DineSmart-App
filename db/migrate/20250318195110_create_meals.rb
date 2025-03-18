class CreateMeals < ActiveRecord::Migration[8.0]
  def change
    create_table :meals do |t|
      t.string :names
      t.text :description
      t.decimal :price, precision: 8, scale: 2
      t.integer :calories
      t.string :ingredients
      t.string :restaurant_name
      t.float :rating

      t.timestamps
    end
  end
end

# database for storing meal's information. 
# it includes of:
# name of meal, description of the meal, price of meal, calories of meal, ingredients of meal, restaurant name, and rating