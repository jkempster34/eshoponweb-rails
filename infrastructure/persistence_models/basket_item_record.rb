class BasketItemRecord < ApplicationRecord
  self.table_name = "basket_items"

  belongs_to :basket, class_name: "BasketRecord", foreign_key: "basket_id"
end
