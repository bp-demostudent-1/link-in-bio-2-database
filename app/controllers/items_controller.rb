class ItemsController < ApplicationController
  def index
    @list_of_items = Item.all
  end
end
