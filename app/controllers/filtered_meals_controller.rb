class FilteredMealsController < ApplicationController
  def index
    @meals = Meal.all.map do |meal|
      {
        name: meal.name,
        description: meal.description,
        price: meal.price,
        rating: meal.rating,  # actual column in `meals`
        restaurant_name: meal.restaurant_name,
        source: 'Meal'
      }
    end

    @menu_products = MenuProduct.all.map do |product|
      {
        name: product.marketing_name,
        description: product.description,
        price: product.price,
        rating: product.average_rating,  # actual column in `menu_products`
        restaurant_name: product.restaurant_name,
        source: 'MenuProduct'
      }
    end 

    combined = @meals + @menu_products
    
    # Apply filters
    if params[:restaurant_name].present?
      combined.select! { |item| item[:restaurant_name]&.downcase&.include?(params[:restaurant_name].downcase) }
    end


  end
end
