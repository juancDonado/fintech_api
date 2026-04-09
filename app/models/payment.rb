class Payment < ApplicationRecord
  validates :amount, presence: true
  validates :amount_charges, presence: true
  validates :currency, presence: true
  validates :payment_type, presence: true
  validates :payment_status, presence: true
  validates :provider, presence: true
  validates :provider_reference, presence: true
end
