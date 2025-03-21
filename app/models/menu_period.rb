class MenuPeriod < ApplicationRecord
  belongs_to :menu
  has_many :menu_products, foreign_key: :menu_period_id, primary_key: :id 
end
