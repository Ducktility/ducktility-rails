class CreateGroupApplications < ActiveRecord::Migration[8.0]
  def change
    create_table :group_applications do |t|
      t.string :name
      t.string :type
      t.integer :status

      t.timestamps
    end
  end
end
