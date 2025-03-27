class AddDietaryInformationToMenuItems < ActiveRecord::Migration[8.0]
  def change
    add_column :menu_items, :is_gluten_free, :boolean
    add_column :menu_items, :is_vegan, :boolean
    add_column :menu_items, :is_vegetarian, :boolean
  end
end
