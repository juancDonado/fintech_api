module Payments
  class ProcessPayment
    def self.call(data)
      new(data).process_payment()
    end

    # Constructor
    def initialize(data)
      @data = data
    end

    # Process the payment
    # @param data [Hash] The data of the payment
    # @return [Hash] The response of the payment
    def process_payment
      begin
        # Select the provider
        provider = Providers::ProviderSelector.call(@data)

        # Process the payment
        result_gateway = provider.process(@data)

        # Save the payment
        payment = save_payment(result_gateway)

        # Normalize the payment
        response = normalize_payment_response(payment)
        response
      rescue StandardError => e
        raise ActionController::BadRequest.new("Error al procesar el pago: #{e.message}")
      end
    end

    # Save the payment in the database
    # @param result_gateway [Hash] The result of the gateway
    # @return [Hash] The payment
    def save_payment(result_gateway)
      begin
        # Check if the payment was successful
        if result_gateway[:status] != 200
          raise ActionController::BadRequest.new(result_gateway[:message])
        end

        # Create the payment data
        payment_data = {
          amount: @data[:amount],
          amount_charges: result_gateway[:data][:normalized][:amount_charged],
          currency: @data[:currency],
          payment_type: @data[:payment_type],
          payment_status: result_gateway[:data][:normalized][:payment_status],
          provider: result_gateway[:data][:normalized][:provider],
          provider_reference: result_gateway[:data][:normalized][:provider_reference],
          details: @data[:details],
          gateway_response: result_gateway[:data][:raw],
          status: result_gateway[:status],
          boolean: true
        }

        puts "payment_data: #{payment_data}"
        # Save the payment in the database
        payment = PaymentRepository.new(payment_data).create_payment()
        payment
      rescue StandardError => e
        Rails.logger.error("Error al guardar el pago: #{e.message}")
        raise ActionController::BadRequest.new(e.message)
      end
    end

    # Normalize the payment response
    # @param payment [Hash] The payment
    # @return [Hash] The normalized payment
    def normalize_payment_response(payment)
      {
        "id": payment[:id],
        "status": payment[:payment_status],
        "amount_charged": payment[:amount_charges],
        "provider_reference": payment[:provider_reference]
      }
    end
  end
end
