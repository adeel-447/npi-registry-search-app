class CreateProviders < ActiveRecord::Migration[8.0]
  def change
    create_table :providers do |t|
      t.text :response_data
      t.integer :npi
      t.timestamps
    end
  end
end