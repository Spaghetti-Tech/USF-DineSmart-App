class MenuProduct < ApplicationRecord
    belongs_to :menu_period, foreign_key: :menu_period_id, optional: true
    belongs_to :menu, optional: true
    has_many :nutrition_facts, dependent: :destroy

end
