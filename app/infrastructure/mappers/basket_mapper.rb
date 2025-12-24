class BasketMapper
  def self.to_domain(record)
    Basket::Basket.new(
      id: record.id,
      buyer_id: record.buyer_id,
      items: record.basket_items.map { |i| BasketItemMapper.to_domain(i) }
    )
  end

  def self.to_record(domain_basket)
    {
      buyer_id: domain_basket.buyer_id
    }
  end
end
