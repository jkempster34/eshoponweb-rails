module Basket
  class BasketRepository < ::GenericRepository
    def last
      raise NotImplementedError
    end
  end
end
