class OrderItemMapper
  def self.to_domain(record)
    Orders::OrderItem.new(
      id: record.id,
      product_name: record.product_name,
      unit_price: record.unit_price,
      units: record.units
    )
  end

  def self.to_record(domain_item)
    {
      product_name: domain_item.product_name,
      unit_price: domain_item.unit_price,
      units: domain_item.units
    }
  end
end
