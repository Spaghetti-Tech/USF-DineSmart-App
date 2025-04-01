class MenuProduct < ApplicationRecord
    belongs_to :menu_period, foreign_key: :menu_period_id, optional: true
    belongs_to :menu, optional: true
    has_many :nutrition_facts, dependent: :destroy
    has_many :reviews, dependent: :delete_all

    def update_average_rating
        avg_rating = reviews.average(:rating)
        update_column(:average_rating, avg_rating)
    end

end
