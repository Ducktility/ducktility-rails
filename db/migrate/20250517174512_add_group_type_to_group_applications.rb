class AddGroupTypeToGroupApplications < ActiveRecord::Migration[8.0]
  def change
    add_column :group_applications, :group_type, :integer, default: 0
  end
end
