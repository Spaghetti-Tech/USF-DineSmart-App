require 'rails_helper'

RSpec.describe "FilteredMealsController", type: :request do
  describe "GET /filtered_meals.json" do
    before do
      Meal.create!(
        name: "Spicy Tuna Roll",
        description: "Fresh tuna with spicy mayo",
        price: 8.50,
        restaurant_name: "Bento Sushi",
        calories: 400,
        protein: 20,
        sodium: 600
      )
    end

    it "returns meals from Bento Sushi" do
      get "/filtered_meals.json", params: { restaurant_name: "Bento" }

      expect(response).to have_http_status(:ok)

      meals = JSON.parse(response.body)

      expect(meals).to be_an(Array)
      expect(meals.any? { |meal| meal["restaurant_name"].to_s.downcase.include?("bento") }).to be true
    end
  end
end
