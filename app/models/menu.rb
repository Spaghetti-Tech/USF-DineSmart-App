class Menu < ApplicationRecord
    has_many :menu_periods,foreign_key: "menu_id", dependent: :destroy # telling rails that a Menu has many MenuPeriods
    has_many :menu_products, dependent: :destroy
    has_many :menu_items, through: :menu_periods # allows `menu.menu_items` to work
end
