class MenuItem < ApplicationRecord
  belongs_to :menu
  belongs_to :menu_period, foreign_key: :period_id, primary_key: :period_id  #  Map using period_id
  has_many :nutrition_facts, dependent: :destroy # tells Rails that each menu item has many nutrition facts
  belongs_to :menu_product, foreign_key: "product_id", primary_key: "product_id", optional: true # Link MenuItem to MenuProduct. this ensures menu_items reference menu_products

end

