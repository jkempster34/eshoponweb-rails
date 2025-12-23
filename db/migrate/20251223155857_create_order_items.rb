class CreateOrderItems < ActiveRecord::Migration[8.1]
  def change
    create_table :order_items do |t|
      t.references :order, null: false, foreign_key: true
      t.string :product_name, null: false
      t.decimal :unit_price, scale: 2, precision: 10, null: false
      t.integer :units, null: false

      t.timestamps
    end
  end
end
