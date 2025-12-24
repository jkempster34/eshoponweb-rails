module Orders
  class OrderItem < BaseEntity
    attr_reader :product_name, :unit_price, :units

    def initialize(id: nil, product_name:, unit_price:, units:)
      @id = id
      @product_name = product_name
      @unit_price = unit_price
      @units = units
    end

    def subtotal
      unit_price * units
    end
  end
end
