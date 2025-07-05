class ChatRoomsController < ApplicationController
  before_action :authenticate_user!
  def index
    @chat_rooms = ChatRoom.all
    @my_rooms = current_user.chat_rooms
  end

  def new
    @chat_room = ChatRoom.new
  end

  def create
    @chat_room = ChatRoom.new(chat_room_params)
    if @chat_room.save
      current_user.chat_rooms << @chat_room
      redirect_to chat_rooms_path, notice: "Chat room created and joined!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @chat_room = ChatRoom.find(params[:id])
    @messages = @chat_room.messages.includes(:user)
  end

  def join
    room = ChatRoom.find(params[:id])
    current_user.chat_rooms << room unless current_user.chat_rooms.include?(room)
    redirect_to chat_rooms_path, notice: "Joined room!"
  end

  def leave
    room = ChatRoom.find(params[:id])
    current_user.chat_rooms.destroy(room)
    redirect_to chat_rooms_path, notice: "Left room!"
  end

  def chat_room_params
    params.require(:chat_room).permit(:name)
  end
end
