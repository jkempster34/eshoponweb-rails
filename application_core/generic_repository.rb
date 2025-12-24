class GenericRepository
  # This is the base interface for simple operations.
  # Domain services depend on this, not on ActiveRecord.
  def find(id)
    raise NotImplementedError
  end

  def list
    raise NotImplementedError
  end

  def save(entity)
    raise NotImplementedError
  end

  def delete(entity)
    raise NotImplementedError
  end
end