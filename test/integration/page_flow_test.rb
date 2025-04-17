require "test_helper"

class PageFlowTest < ActionDispatch::IntegrationTest
  test "can see the sign in page" do
    get "/"
    assert_dom "h1", "USF DineSmart"
  end
end
