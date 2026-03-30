class ItemsController < ApplicationController
  # Get all Todo items grouped by their parent items.
    # @response Array<GroupResource>
    def index
      limit  = params[:limit]  || 10
      offset = params[:offset] || 0
      groups = Group.includes(:items).limit(limit).offset(offset)

      render json: GroupResource.new(groups)
    end

    # Create a new Todo item.
    # @request { item: { content: String, group_id: Integer } }
    # @response ItemResource
    # @response 422 { errors: Array<String> }
    def create
      item = Item.create!(item_params)
      render json: ItemResource.new(item)
      Rage::Cable.broadcast("todo-items", { action: "new-item", data: item })
      ItemUpdate.enqueue(item)
    end

    private

    def item_params
      params.fetch(:item).slice(:content, :group_id)
    end
  end
  # [@rage](file:///home/utkarsh/Documents/WorkLab/ruby/rage)

  # Pls scan this entiure directory, It contains the code of ruby framework called rage, Explain me how rage works defer under the hood

  # How it creates WAL LOgs in memory beofre spawning a background fiber, then how it spawns that fiber and when defer process is done it changes wal logfs to reflect that this task is done and removes it from queue
