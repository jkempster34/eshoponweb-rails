class UserRecord < ApplicationRecord
  self.table_name = "users"

  has_many :orders,
    class_name: "OrderRecord",
    foreign_key: :buyer_id,
    inverse_of: :buyer
end
