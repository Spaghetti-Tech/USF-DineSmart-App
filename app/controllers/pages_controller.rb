class PagesController < ApplicationController
  def index
    @menuproduct = MenuProduct.all;
    @meal = Meal.all;
  end
end
