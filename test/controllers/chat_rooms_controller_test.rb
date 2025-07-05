require "test_helper"

class ChatRoomsControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @user = users(:one)
    sign_in @user
    @chat_room = chat_rooms(:one)
  end

  test "should get index" do
    get chat_rooms_url
    assert_response :success
  end

  test "should get new" do
    get new_chat_room_url
    assert_response :success
  end

  test "should create chat room" do
    post chat_rooms_url, params: { chat_room: { name: "Test Room" } }
    assert_response :redirect
  end

  test "should join chat room" do
    post join_chat_room_url(chat_rooms(:one))
    assert_response :redirect
    assert_redirected_to chat_rooms_url
  end

  test "should leave chat room" do
    delete leave_chat_room_url(chat_rooms(:one))
    assert_response :redirect
    assert_redirected_to chat_rooms_url
  end
end
