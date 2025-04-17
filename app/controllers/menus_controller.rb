class MenusController < ApplicationController
    def bento_sushi
      @meals = Meal.where(restaurant_name: "Bento Sushi")
    end
  
    def dining_hub
      @menu_products = MenuProduct.includes(:nutrition_facts)
                                  .where(restaurant_name: "Dining Hub")
    end
  end
  