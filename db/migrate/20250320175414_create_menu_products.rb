class CreateMenuProducts < ActiveRecord::Migration[8.0]
  def change
    create_table :menu_products do |t|
      t.string :product_id
      t.string :marketing_name
      t.text :description
      t.string :image_url
      t.decimal :price

      t.timestamps
    end
  end
end
