class BasketItemMapper
  def self.to_domain(record)
    Basket::BasketItem.new(
      id: record.id,
      product_id: record.product_id,
      product_name: record.product_name,
      unit_price: record.unit_price,
      quantity: record.quantity
    )
  end

  def self.to_record(domain_item)
    {
      product_id: domain_item.product_id,
      product_name: domain_item.product_name,
      unit_price: domain_item.unit_price,
      quantity: domain_item.quantity
    }
  end
end
