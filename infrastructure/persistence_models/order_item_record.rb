class OrderItemRecord < ApplicationRecord
  self.table_name = "order_items"

  belongs_to :order,
    class_name: "OrderRecord",
    foreign_key: :order_id,
    inverse_of: :order_items
end
