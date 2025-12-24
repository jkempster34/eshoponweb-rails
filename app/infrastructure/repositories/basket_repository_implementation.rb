class BasketRepositoryImplementation < Basket::BasketRepository
  def find(id)
    record = BasketRecord.includes(:basket_items).find_by(id: id)
    return nil unless record

    BasketMapper.to_domain(record)
  end

  def save(domain_basket)
    record = BasketRecord.find_or_initialize_by(id: domain_basket.id)
    record.update!(BasketMapper.to_record(domain_basket))

    record
  end

  def last
    record = BasketRecord.includes(:basket_items).last

    BasketMapper.to_domain(record)
  end
end

