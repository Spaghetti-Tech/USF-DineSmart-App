class CreateNutritionFacts < ActiveRecord::Migration[8.0]
  def change
    create_table :nutrition_facts do |t|
      t.references :menu_item, null: false, foreign_key: true
      t.string :name
      t.string :value
      t.string :unit

      t.timestamps
    end
  end
end
