class CreateArtistApplications < ActiveRecord::Migration[8.0]
  def change
    create_table :artist_applications do |t|
      t.string :name
      t.references :group_application, null: false, foreign_key: true

      t.timestamps
    end
  end
end
