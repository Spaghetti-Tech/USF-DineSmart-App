class FilteredMealsController < ApplicationController
  def index
    @vibe_messages = [
    "😋 Bon appétit! May your meal be as awesome as you are.",
    "🥗 Lettuce celebrate good meals together!",
    "🧀 You’re grate — have a gouda day!",
    "🍩 Donut worry, be happy — and enjoy your food!",
    "☀️ Fuel up and shine bright — you’ve got this!",
    "🐂 Mooooove over stress — time to feast!",
    "🌮 You had me at taco. Let’s eat!"
    ]

    @random_message = @vibe_messages.sample

    @filtered_meals = []
    if params[:commit].present? || params[:restaurant_name].present? || params[:min_price].present?
      @meals = Meal.all.map do |meal|
        {
          name: meal.name,
          description: meal.description,
          price: meal.price,
          rating: meal.rating,  # actual column in `meals`
          restaurant_name: meal.restaurant_name,
          calories: meal.calories,
          protein: meal.protein,
          sodium: meal.sodium,
          source: "Meal"
        }
      end

      # MenuProduct data: nutrition extracted from nutrition_facts
      @menu_products = MenuProduct.includes(:nutrition_facts).all.map do |product|
        nutrition = product.nutrition_facts.each_with_object({}) do |fact, hash|
          case fact.name.strip.downcase
          when "calories" then hash[:calories] = fact.value.to_f
          when "protein" then hash[:protein] = fact.value.to_f
          when "sodium" then hash[:sodium] = fact.value.to_f
          end
        end
        puts "Nutrition Facts for #{product.marketing_name}: #{nutrition}"

        {
          name: product.marketing_name,
          description: product.description,
          price: product.price,
          rating: product.average_rating,  # actual column in `menu_products`
          restaurant_name: product.restaurant_name,
          calories: nutrition[:calories],
          protein: nutrition[:protein],
          sodium: nutrition[:sodium],        
          source: "MenuProduct"
        }
      end 

      combined = @meals + @menu_products

      # Apply filters
      if params[:restaurant_name].present?
        combined.select! { |item| item[:restaurant_name]&.downcase&.include?(params[:restaurant_name].downcase) }
      end

      if params[:min_price].present?
        combined.select! { |item| item[:price].to_f >= params[:min_price].to_f }
      end

      if params[:max_price].present?
        combined.select! { |item| item[:price].to_f <= params[:max_price].to_f }
      end

      if params[:min_rating].present?
        combined.select! { |item| item[:rating].to_f >= params[:min_rating].to_f }
      end

      if params[:max_rating].present?
        combined.select! { |item| item[:rating].to_f <= params[:max_rating].to_f }
      end

      if params[:min_calories].present?
        combined.select! { |item| item[:calories].to_f >= params[:min_calories].to_f }
      end

      if params[:max_calories].present?
        combined.select! { |item| item[:calories].to_f <= params[:max_calories].to_f }
      end

      if params[:min_protein].present?
        combined.select! { |item| item[:protein].to_f >= params[:min_protein].to_f }
      end

      if params[:max_protein].present?
        combined.select! { |item| item[:protein].to_f <= params[:max_protein].to_f }
      end

      if params[:min_sodium].present?
        combined.select! { |item| item[:sodium].to_f >= params[:min_sodium].to_f }
      end

      if params[:max_sodium].present?
        combined.select! { |item| item[:sodium].to_f <= params[:max_sodium].to_f }
      end    

      @filtered_meals = combined

    end
  end
end
