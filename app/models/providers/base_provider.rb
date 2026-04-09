module Providers
  class BaseProvider
    def initialize(payment_type)
      @payment_type = payment_type
    end

    def process(data)
      raise NotImplementedError
    end

    def calculate_charge(amount)
      raise NotImplementedError
    end

    def normalize_response(data)
      raise NotImplementedError
    end

    def get_payment_status(transaction_state)
      raise NotImplementedError
    end
  end
end
