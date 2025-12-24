class OrderRecord < ApplicationRecord
  self.table_name = "orders"

  belongs_to :buyer,
    class_name: "UserRecord",
    foreign_key: :buyer_id,
    inverse_of: :orders

  has_many :order_items,
    class_name: "OrderItemRecord",
    foreign_key: :order_id,
    dependent: :destroy,
    inverse_of: :order

  store_accessor :ship_to_address,
    :street, :city, :state, :country, :zipcode
end
