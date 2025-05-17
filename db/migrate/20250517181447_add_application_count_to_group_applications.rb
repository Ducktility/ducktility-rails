class AddApplicationCountToGroupApplications < ActiveRecord::Migration[8.0]
  def change
    add_column :group_applications, :application_count, :integer, default: 0
  end
end
