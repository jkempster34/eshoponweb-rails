module Basket
  class Basket
    attr_reader :id, :buyer_id, :items

    def initialize(id:, buyer_id:, items:)
      @id = id
      @buyer_id = buyer_id
      @items = items
    end

    def empty?
      items.empty?
    end

    def total
      items.sum(&:subtotal)
    end
  end
end
