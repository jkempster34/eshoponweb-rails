module Basket
  class BasketItem < BaseEntity
    attr_reader :id, :product_id, :product_name, :unit_price, :quantity

    def initialize(id: nil, product_id:, product_name:, unit_price:, quantity:)
      @id = id
      @product_id = product_id
      @product_name = product_name
      @unit_price = unit_price
      @quantity = quantity
    end

    def subtotal
      unit_price * quantity
    end
  end
end
