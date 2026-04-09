module Api
  module V1
    class PaymentsController < ApplicationController
      def create
        response = Payments::ProcessPayment.call(payment_params)
        render json: response
      end

      private

      def payment_params
        params.require(:payment).permit(:amount, :currency, :payment_type, details: {})
      end
    end
  end
end
