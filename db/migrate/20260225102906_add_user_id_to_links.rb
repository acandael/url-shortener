class AddUserIdToLinks < ActiveRecord::Migration[8.1]
  def change
    add_column :links, :user_id, :string
    add_column :links, :integer, :string
  end
end
