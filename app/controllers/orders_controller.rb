class OrdersController < ApplicationController
  def index
    repo = Container.resolve(Orders::OrderRepository)
    @orders = repo.list_for_user(current_user_id)
  end

  def show
    repo = Container.resolve(Orders::OrderRepository)
    @order = repo.find_with_items(params[:id])
  end
end
