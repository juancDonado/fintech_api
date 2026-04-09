class PaymentRepository
  # Constructor
  # @param data [Hash] The data of the payment
  def initialize(data)
    @data = data
  end

  # Create a payment
  # @return [Payment] The payment
  def create_payment
    payment = Payment.create!(@data)
    payment
  end
end
