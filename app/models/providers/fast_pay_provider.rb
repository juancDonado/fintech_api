module Providers
  class FastPayProvider < Providers::BaseProvider
    def self.call(data)
      new(data).call
    end

    def initialize(data)
      @data = data
    end

    # Process the payment
    # @param data [Hash] The data of the payment
    # @return [Hash] The response of the payment
    def process(data)
      # Simulate the response from fast_pay
      response_gateway =  simulate_response

      response = normalize_response(data, response_gateway)
      response
    end

    # Simulate the response from the gateway
    # @return [Hash] The response of the gateway
    def simulate_response
      { "status": "succeeded", "charge_id": "123" }
    end

    # Calculate the commission
    # @param amount [Float] The amount of the payment
    # @return [Float] The commission
    def calculate_charge(amount)
      commission = amount * 0.03
      commission
    end

    # Normalize the response of the gateway
    # @param data [Hash] The data of the payment
    # @param response_gateway [Hash] The response of the gateway
    # @return [Hash] The normalized response
    def normalize_response(data, response_gateway)
      # Check if the transaction was successful
      if response_gateway[:status] != "succeeded"
        {
          "status": 400,
          "message": "Transacción Fallida",
          "data": {
            "raw": response_gateway
          }
        }
      else
        # Calculate the commission
        commission = calculate_charge(data[:amount])
        {
          "status": 200,
          "message": "Transacción Exitosa",
          "data": {
            "raw": response_gateway,
            "normalized": {
              "provider": "fast_pay",
              "provider_reference": response_gateway[:charge_id],
              "amount_charged": data[:amount] + commission,
              "payment_status": get_payment_status(response_gateway[:status])
            }
          }
        }
      end
    end

    # Get the payment status
    # @param transaction_state [String] The state of the transaction
    # @return [String] The payment status
    def get_payment_status(transaction_state)
      case transaction_state
      when "succeeded"
        "approved"
      when "error"
        "rejected"
      end
    end
  end
end
