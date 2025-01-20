class AddIndexToProvidersNpi < ActiveRecord::Migration[8.0]
  def change
    add_index :providers, :npi
  end
end