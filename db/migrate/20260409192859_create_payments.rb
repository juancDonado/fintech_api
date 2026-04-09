class CreatePayments < ActiveRecord::Migration[8.1]
  def change
    create_table :payments do |t|
      t.decimal :amount, null: false, precision: 10, scale: 2
      t.decimal :amount_charges, null: false, precision: 10, scale: 2
      t.string :currency, null: false, default: "USD"
      t.string :payment_type, null: false
      t.string :payment_status, null: false
      t.string :provider, null: false
      t.string :provider_reference, null: false
      t.jsonb :details, null: true
      t.jsonb :gateway_response, null: true
      t.boolean :status, null: false, default: true
      t.timestamps
    end
  end
end
