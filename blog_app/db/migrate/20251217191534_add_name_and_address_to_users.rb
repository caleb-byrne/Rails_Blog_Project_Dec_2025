class AddNameAndAddressToUsers < ActiveRecord::Migration[7.1]
  def change
    add_column :users, :address, :string unless column_exists?(:users, :address)
  end
end
