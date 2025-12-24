class Container
  @registrations = {}

  class << self
    def register(abstract_key, concrete_key)
      @registrations[abstract_key] = concrete_key
    end

    def resolve(abstract_class)
      abstract_key = abstract_class.name
      concrete_key = @registrations[abstract_key]
      raise "No registration for #{abstract_key}" unless concrete_key

      Object.const_get(concrete_key).new
    end
  end
end

Container.register("Orders::OrderRepository", "OrderRepositoryImplementation")
Container.register("Basket::BasketRepository", "BasketRepositoryImplementation")

