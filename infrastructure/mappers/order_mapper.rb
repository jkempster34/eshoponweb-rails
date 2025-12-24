class OrderMapper
  def self.to_domain(record)
    Orders::Order.new(
      id: record.id,
      buyer_id: record.buyer_id,
      ship_to_address: record.ship_to_address,
      items: record.order_items.map { |i| OrderItemMapper.to_domain(i) }
    )
  end

  def self.to_record(domain)
    OrderRecord.new(
      id: domain.id,
      buyer_id: domain.buyer_id,
      ship_to_address: domain.ship_to_address,
      order_date: domain.order_date
    )
  end
end
