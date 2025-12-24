class CheckoutsController < ApplicationController
  def new
    repo = Container.resolve(Basket::BasketRepository)
    @basket = repo.find(params[:basket_id])

    @shipping_address = {
      street: "123 Market Street",
      city: "Manchester",
      state: "Greater Manchester",
      country: "UK",
      zipcode: "M1 1AA"
    }
  end

  def create
    service = OrderService.new(
      order_repository:  Container.resolve(Orders::OrderRepository),
      basket_repository: Container.resolve(Basket::BasketRepository)
    )

    order = service.create_order_from_basket(
      basket_id: params[:basket_id],
      buyer_id: current_user_id,
      shipping_address: checkout_params[:shipping_address]
    )

    redirect_to orders_path(order.id), notice: "Order created successfully"
  end

  private

  def checkout_params
    params.require(:checkout).permit(
      shipping_address: [:street, :city, :state, :country, :zipcode]
    )
  end
end
