module Providers
  class BankioProvider < Providers::BaseProvider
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
      { "transaction_state": "processed", "ref_code": "ABC-999" }
    end

    # Calculate the commission
    # @param amount [Float] The amount of the payment
    # @return [Float] The commission
    def calculate_charge(amount)
      commission = 2.50
      commission
    end

    # Normalize the response of the gateway
    # @param data [Hash] The data of the payment
    # @param response_gateway [Hash] The response of the gateway
    # @return [Hash] The normalized response
    def normalize_response(data, response_gateway)
      # Check if the transaction was successful
      if response_gateway[:transaction_state] != "processed"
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
              "provider": "bankio",
              "provider_reference": response_gateway[:ref_code],
              "amount_charged": data[:amount] + commission,
              "payment_status": get_payment_status(response_gateway[:transaction_state])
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
      when "processed"
        "approved"
      when "error"
        "rejected"
      end
    end
  end
end
