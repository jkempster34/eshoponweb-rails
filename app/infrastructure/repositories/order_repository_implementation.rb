# This is the infrastructure implementation of the domain interface
# It uses ActiveRecord to satisfy the domain repository interface.
# Inheriting from the domain repo is one way to mock proper typed interfaces
class OrderRepositoryImplementation < Orders::OrderRepository
  def find_with_items(id)
    record = OrderRecord
      .includes(:order_items)
      .find_by(id: id)

    record && OrderMapper.to_domain(record)
  end

  def list_for_user(buyer_id)
    OrderRecord
      .includes(:order_items)
      .where(buyer_id: buyer_id)
      .map { |record| OrderMapper.to_domain(record) }
  end

  def save(domain_order)
    record = OrderRecord.create!(
      buyer_id: domain_order.buyer_id,
      order_date: domain_order.order_date,
      ship_to_address: domain_order.ship_to_address
    )

    domain_order.items.each do |item|
      OrderItemRecord.create!(
        order_id: record.id,
        product_name: item.product_name,
        unit_price: item.unit_price,
        units: item.units
      )
    end

    OrderMapper.to_domain(record)
  end
end

