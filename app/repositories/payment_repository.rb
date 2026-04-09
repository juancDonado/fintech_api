class PaymentRepository
  def initialize(data)
    @data = data
  end
  def create_payment(data)
    payment  = Payment.create(data)
    payment.save!
    payment
  end
end
