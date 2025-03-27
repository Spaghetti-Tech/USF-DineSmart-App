class CreateMenuPeriods < ActiveRecord::Migration[8.0]
  def change
    create_table :menu_periods do |t|
      t.string :period_id
      t.string :name
      t.boolean :is_active
      t.references :menu, null: false, foreign_key: true
      t.datetime :start_time
      t.datetime :end_time

      t.timestamps
    end
  end
end
# Stores different meal periods (Lunch, Dinner, Allday).