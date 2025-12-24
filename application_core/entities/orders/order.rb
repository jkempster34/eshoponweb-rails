module Orders
  class Order < BaseEntity
    attr_reader :id, :buyer_id, :order_date, :ship_to_address

    def initialize(id: nil, buyer_id:, order_date: Time.now, ship_to_address:, items:)
      @id = id
      @buyer_id = buyer_id
      @order_date = order_date
      @ship_to_address = ship_to_address
      @items = items.freeze
    end

    def items
      @items
    end

    def total
      @items.sum(&:subtotal)
    end
  end
end
