class CreateOrders < ActiveRecord::Migration[8.1]
  def change
    create_table :orders do |t|
      t.references :buyer, null: false, foreign_key: { to_table: :users }
      t.json :ship_to_address, null: false
      t.datetime :order_date, null: false

      t.timestamps
    end
  end
end
