require "test_helper"

class MessageTest < ActiveSupport::TestCase
  def setup
    @user = User.create!(email: "test@example.com", password: "password", display_name: "TestUser")
    @chat_room = ChatRoom.create!(name: "General")
    @message = Message.new(content: "Hello world", user: @user, chat_room: @chat_room)
  end

  test "valid message" do
    assert @message.valid?
  end

  test "content should be present" do
    @message.content = ""
    assert_not @message.valid?
  end

  test "must belong to a user" do
    @message.user = nil
    assert_not @message.valid?
  end

  test "must belong to a chat room" do
    @message.chat_room = nil
    assert_not @message.valid?
  end
end
