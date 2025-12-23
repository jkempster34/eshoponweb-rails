class BaseRepository
  def initialize(record_class, mapper)
    @record_class = record_class
    @mapper = mapper
  end

  def find(id)
    record = @record_class.find_by(id: id)
    record && @mapper.to_domain(record)
  end

  def all
    @record_class.all.map { |r| @mapper.to_domain(r) }
  end

  def list(filters = {})
    scope = @record_class.all
    filters.each { |k, v| scope = scope.where(k => v) }
    scope.map { |r| @mapper.to_domain(r) }
  end

  def count(filters = {})
    scope = @record_class.all
    filters.each { |k, v| scope = scope.where(k => v) }
    scope.count
  end

  def save(domain)
    record = @mapper.to_record(domain)
    record.save!
    record
  end

  def delete(domain)
    record = @record_class.find(domain.id)
    record.destroy!
  end
end
