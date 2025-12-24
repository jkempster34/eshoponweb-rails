# A domain service represents domain logic that:
# - spans multiple aggregates (Basket + Order)
# - does not belong to a single entity
# - expresses a business operation (Checkout)
#
# It is not:
# - a controller concern
# - a use case / application service
# - tied to HTTP, UI, or frameworks
class OrderService
  def initialize(order_repository:, basket_repository:)
    # Domain services depend on repository interfaces,
    # not ActiveRecord or infrastructure details.
    @order_repository = order_repository
    @basket_repository = basket_repository
  end

  # - loads a Basket
  # - validates it
  # - converts BasketItems to OrderItems
  # - creates an Order aggregate
  def create_order_from_basket(basket_id:, buyer_id:, shipping_address:)
    basket = @basket_repository.find(basket_id)
    raise "Basket not found" unless basket

    raise "Cannot checkout an empty basket" if basket.items.empty?

    order = Orders::Order.new(
      buyer_id: buyer_id,
      ship_to_address: shipping_address,
      items: build_order_items_from(basket)
    )

    @order_repository.save(order)

    order
  end

  private

  # Convert basket items into OrderItem domain objects.
  # This is domain logic, not mapping logic.
  def build_order_items_from(basket)
    basket.items.map do |item|
      Orders::OrderItem.new(
        product_name: item.product_name,
        unit_price: item.unit_price,
        units: item.quantity
      )
    end
  end
end
