# This is the domain contract (best we can do without interfaces).
# It defines what the domain expects a repository to do.
# It does not know or care about ActiveRecord, SQL etc.
# Infrastructure layer must implement this interface.
module Orders
  class OrderRepository < ::GenericRepository
    def find_with_items(id)
      raise NotImplementedError
    end

    def list_for_user(user_id)
      raise NotImplementedError
    end
  end
end
