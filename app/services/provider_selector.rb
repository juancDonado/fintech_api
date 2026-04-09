module Providers
  class ProviderSelector
    def self.call(payment_type)
      case payment_type
      when "credit_card"
          FastPayProvider.new
      end
    end
  end
end
