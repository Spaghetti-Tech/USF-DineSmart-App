class AddNutritionFieldsToMeals < ActiveRecord::Migration[8.0]
  def change
    add_column :meals, :serving_size, :integer
    add_column :meals, :calories_from_fat, :integer
    add_column :meals, :total_fat, :float
    add_column :meals, :saturated_fat, :float
    add_column :meals, :trans_fat, :float
    add_column :meals, :cholesterol, :integer
    add_column :meals, :sodium, :integer
    add_column :meals, :carbohydrates, :integer
    add_column :meals, :fiber, :float
    add_column :meals, :sugars, :float
    add_column :meals, :protein, :float
    rename_column :meals, :names, :name
  end
end
