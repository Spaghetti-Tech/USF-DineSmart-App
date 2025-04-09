class DropMenuItemsTable < ActiveRecord::Migration[8.0]
  def change
    drop_table :menu_items
  end
end
