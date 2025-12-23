module Orders
  # A Value Object is from Domain‑Driven Design. It’s used when something:
  # - has no identity (unlike an entity)
  # - is defined only by its data
  # - should be immutable
  # - belongs to an entity but is not itself an entity
  class Address
    attr_reader :street, :city, :state, :country, :zipcode

    def initialize(street:, city:, state:, country:, zipcode:)
      @street = street
      @city = city
      @state = state
      @country = country
      @zipcode = zipcode
    end
  end
end
