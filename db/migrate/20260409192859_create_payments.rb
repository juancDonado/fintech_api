class CreatePayments < ActiveRecord::Migration[8.1]
  def change
    create_table :payments do |t|
      t.decimal :amount
      t.decimal :amount_charges
      t.string :currency
      t.string :payment_type
      t.string :payment_status
      t.string :provider
      t.string :provider_reference
      t.jsonb :details
      t.jsonb :gateway_response
      t.string :status
      t.string :boolean

      t.timestamps
    end
  end
end
