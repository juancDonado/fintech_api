module Providers
  class FastPayProvider < BaseProvider
    def self.call(data)
      new(data).call
    end

    def initialize(data)
      @data = data
    end

    def process(data)
      # Simulate the response from fast_pay
      response_gateway =  { "status": "succeeded", "charge_id": "123" }.
      response = normalize_response(response_gateway)
      response
    end

    def calculate_charge(amount)
    end

    def normalize_response(data)
      {
        "id": "uuid-interno",
        "status": "approved",
        "amount_charged": 1030.0, # Monto + comisión
        "provider_reference": "123"
      }
    end
  end
end
