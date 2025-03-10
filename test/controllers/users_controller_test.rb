require "test_helper"

class UsersControllerTest < ActionDispatch::IntegrationTest
  # Set up a user before each test
  setup do
    @user = users(:john) 
    sign_in @user
  end

  test "should get show" do
    get users_show_url
    assert_response :success
  end
end
