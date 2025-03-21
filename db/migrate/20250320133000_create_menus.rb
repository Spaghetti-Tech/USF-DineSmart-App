class CreateMenus < ActiveRecord::Migration[8.0]
  def change
    create_table :menus do |t|
      t.string :menu_id
      t.string :name
      t.string :location_id
      t.datetime :start_date
      t.datetime :end_date

      t.timestamps
    end
  end
end

# Stores general menu information.