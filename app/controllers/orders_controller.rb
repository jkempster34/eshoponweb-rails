class OrdersController < ApplicationController
  def index
    repo = OrderRepository.new
    @orders = repo.list_for_user(current_user_id)
  end

  def show
    repo = OrderRepository.new
    @order = repo.find_with_items(params[:id])
  end
end