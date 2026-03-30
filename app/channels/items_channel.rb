class ItemsChannel < Rage::Cable::Channel
  def subscribed
    stream_from "todo-items"
  end
end
