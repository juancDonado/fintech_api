module Api
  module V1
    module Payments
      class PaymentsController < ApplicationController
        def create
          render json: { message: "Hello World" }
        end
      end
    end
  end
end
