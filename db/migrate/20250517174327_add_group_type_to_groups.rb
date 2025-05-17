class AddGroupTypeToGroups < ActiveRecord::Migration[8.0]
  def change
    add_column :groups, :group_type, :integer, default: 0
  end
end
