class AddMenuPeriodToMenuProducts < ActiveRecord::Migration[8.0]
  def change
    add_column :menu_products, :menu_period_id, :integer
    add_column :menu_products, :menu_id, :integer
  end
end
