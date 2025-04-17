class PagesController < ApplicationController
  def index
    @menuproduct = MenuProduct.all;
    @meal = Meal.all;
  end

  def bento_sushi
    @meal = Meal.all;
  end

  def dining_hub
    @menuproduct = MenuProduct.all;
  end
end
