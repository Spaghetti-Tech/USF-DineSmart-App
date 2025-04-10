require "test_helper"

class FilteredMealsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get filtered_meals_index_url
    assert_response :success
  end
end
