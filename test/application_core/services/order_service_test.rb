require "test_helper"
require "minitest/mock"

class OrderServiceTest < ActiveSupport::TestCase
  test "creates an order from a basket" do
    order_repo  = Minitest::Mock.new
    basket_repo = Minitest::Mock.new
    service = OrderService.new(
      order_repository: order_repo,
      basket_repository: basket_repo
    )
    basket_item = Basket::BasketItem.new(
      id: 10,
      product_id: 123,
      product_name: "Mouse",
      unit_price: 25.0,
      quantity: 2
    )
    basket = Basket::Basket.new(
      id: 1,
      buyer_id: 99,
      items: [basket_item]
    )
    shipping_address = {
      street: "123 Market Street",
      city: "Manchester",
      state: "Greater Manchester",
      country: "UK",
      zipcode: "M1 1AA"
    }
    basket_repo.expect(:find, basket, [1])
    order_repo.expect(:save, true) do |order|
      assert_equal 99, order.buyer_id
      assert_equal shipping_address, order.ship_to_address

      item = order.items.first
      assert_equal "Mouse", item.product_name
      assert_equal 25.0, item.unit_price
      assert_equal 2, item.units
    end

    service.create_order_from_basket(
      basket_id: 1,
      buyer_id: 99,
      shipping_address: shipping_address
    )

    basket_repo.verify
    order_repo.verify
  end
end
