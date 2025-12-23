class OrderRepository < BaseRepository
  def initialize
    super(OrderRecord, OrderMapper)
  end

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
end

