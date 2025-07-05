require "test_helper"

class ChatRoomUserTest < ActiveSupport::TestCase
  def setup
    @user = User.create!(email: "test@example.com", password: "password", display_name: "TestUser")
    @chat_room = ChatRoom.create!(name: "General")
    @chat_room_user = ChatRoomUser.new(user: @user, chat_room: @chat_room)
  end

  test "valid chat room user" do
    assert @chat_room_user.valid?
  end

  test "must belong to a user" do
    @chat_room_user.user = nil
    assert_not @chat_room_user.valid?
  end

  test "must belong to a chat room" do
    @chat_room_user.chat_room = nil
    assert_not @chat_room_user.valid?
  end
end
