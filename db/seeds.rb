user = UserRecord.find_or_create_by!(
  id: 1,
  email: "buyer@example.com"
)

order1 = OrderRecord.create!(
  buyer_id: user.id,
  order_date: Time.now - 3.days,
  ship_to_address: {
    street: "123 Market Street",
    city: "Manchester",
    state: "Greater Manchester",
    country: "UK",
    zipcode: "M1 1AA"
  }
)

order2 = OrderRecord.create!(
  buyer_id: user.id,
  order_date: Time.now - 1.day,
  ship_to_address: {
    street: "45 High Road",
    city: "Altrincham",
    state: "Cheshire",
    country: "UK",
    zipcode: "WA14 1AB"
  }
)

OrderItemRecord.create!(
  order_id: order1.id,
  product_name: "Wireless Mouse",
  unit_price: 25.00,
  units: 2
)

OrderItemRecord.create!(
  order_id: order1.id,
  product_name: "Keyboard",
  unit_price: 45.00,
  units: 1
)

OrderItemRecord.create!(
  order_id: order2.id,
  product_name: "USB-C Cable",
  unit_price: 10.00,
  units: 3
)
