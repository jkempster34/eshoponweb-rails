# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2025_12_23_174353) do
  create_table "basket_items", force: :cascade do |t|
    t.integer "basket_id", null: false
    t.datetime "created_at", null: false
    t.integer "product_id", null: false
    t.string "product_name", null: false
    t.integer "quantity", null: false
    t.decimal "unit_price", null: false
    t.datetime "updated_at", null: false
    t.index ["basket_id"], name: "index_basket_items_on_basket_id"
  end

  create_table "baskets", force: :cascade do |t|
    t.integer "buyer_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["buyer_id"], name: "index_baskets_on_buyer_id"
  end

  create_table "order_items", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "order_id", null: false
    t.string "product_name", null: false
    t.decimal "unit_price", precision: 10, scale: 2, null: false
    t.integer "units", null: false
    t.datetime "updated_at", null: false
    t.index ["order_id"], name: "index_order_items_on_order_id"
  end

  create_table "orders", force: :cascade do |t|
    t.integer "buyer_id", null: false
    t.datetime "created_at", null: false
    t.datetime "order_date", null: false
    t.json "ship_to_address", null: false
    t.datetime "updated_at", null: false
    t.index ["buyer_id"], name: "index_orders_on_buyer_id"
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email", null: false
    t.datetime "updated_at", null: false
  end

  add_foreign_key "basket_items", "baskets"
  add_foreign_key "baskets", "users", column: "buyer_id"
  add_foreign_key "order_items", "orders"
  add_foreign_key "orders", "users", column: "buyer_id"
end
