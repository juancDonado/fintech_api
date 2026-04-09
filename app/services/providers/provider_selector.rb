module Providers
  class ProviderSelector
    def self.call(data)
      case data[:payment_type]
      when "credit_card"
        Providers::FastPayProvider.new(data)
      when "bank_transfer"
        Providers::BankioProvider.new(data)
      else
        raise ActionController::BadRequest.new("Tipo de pago no soportado")
      end
    end
  end
end
