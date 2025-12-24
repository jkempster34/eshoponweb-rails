class BasketsController < ApplicationController
  def show
    repo = Container.resolve(Basket::BasketRepository)

    @basket = repo.last
  end
end
