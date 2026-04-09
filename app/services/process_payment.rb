module Payment
  class ProcessPayment
    def self.call(data)
      new.(data).call
    end

    def initialize(data)
      @data = data
    end

    def process_payment(data)
      provider = Providers::ProviderSelector.call(data[:payment_type])
      result_gateway = provider.process(data)

      # Save in DB
      payment = PaymentRepository.new(data).create_payment()
    end
  end
end
