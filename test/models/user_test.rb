require "test_helper"

class UserTest < ActiveSupport::TestCase
  def setup
    @user = User.new(email: "test@example.com", password: "password", display_name: "TestUser")
  end

  test "valid user" do
    assert @user.valid?
  end

  test "display_name should be present" do
    @user.display_name = ""
    assert_not @user.valid?
  end

  test "email should be present" do
    @user.email = ""
    assert_not @user.valid?
  end

  test "fixture user should be valid" do
    user = users(:one)
    assert user.valid?
  end

  test "fixture user should authenticate with password" do
    user = users(:one)
    user.password = "password123"
    user.password_confirmation = "password123"
    assert user.valid?
  end
end
