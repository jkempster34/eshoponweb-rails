class CreateBasketItems < ActiveRecord::Migration[8.1]
  def change
    create_table :basket_items do |t|
      t.references :basket, null: false, foreign_key: true
      t.integer :product_id, null: false
      t.string :product_name, null: false
      t.decimal :unit_price, null: false
      t.integer :quantity, null: false

      t.timestamps
    end
  end
end
