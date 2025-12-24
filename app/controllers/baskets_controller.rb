class BasketsController < ApplicationController
  def show
    @basket = BasketRepository.new.last
  end
end
