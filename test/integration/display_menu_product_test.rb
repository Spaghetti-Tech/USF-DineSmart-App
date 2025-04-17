require "test_helper"

class DisplayMenuProductTest < ActionDispatch::IntegrationTest
  test "can see view menu product page" do
    get "/menu_products/1"
    assert_dom "h1", "USF DineSmart"
  end
end
