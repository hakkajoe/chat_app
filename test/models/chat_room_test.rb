require "test_helper"

class ChatRoomTest < ActiveSupport::TestCase
  def setup
    @chat_room = ChatRoom.new(name: "General")
  end

  test "valid chat room" do
    assert @chat_room.valid?
  end

  test "name should be present" do
    @chat_room.name = ""
    assert_not @chat_room.valid?
  end
end
