class CreateMenuItems < ActiveRecord::Migration[8.0]
  def change
    create_table :menu_items do |t|
      t.string :product_id
      t.string :marketing_name
      t.text :description
      t.decimal :price
      t.integer :calories
      t.text :ingredients
      t.string :category
      t.string :image_url
      t.references :menu, null: false, foreign_key: true
      t.references :period, null: false, foreign_key: true

      t.timestamps
    end
  end
end
# Stores individual menu products.