class Review < ApplicationRecord
  belongs_to :user
  belongs_to :menu_product, counter_cache: true

  validates :rating, numericality: { only_intefer: true, greater_than_or_equal_to: 1, less_than_or_equal_to: 5}

  after_commit :update_final_rating, on: [:create, :update]

  def update_final_rating
    menu_product.update_average_rating
  end
end
