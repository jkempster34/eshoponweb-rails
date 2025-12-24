class BasketRecord < ApplicationRecord
  self.table_name = "baskets"

  has_many :basket_items, class_name: "BasketItemRecord", foreign_key: "basket_id"
end
