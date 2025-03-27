class ChangeMenuItemToMenuProductInNutritionFacts < ActiveRecord::Migration[8.0]
  def change
    # Remove the existing foreign key and column
    remove_reference :nutrition_facts, :menu_item, foreign_key: true

    # Add new reference to menu_products
    add_reference :nutrition_facts, :menu_product, null: false, foreign_key: true
  end
end
