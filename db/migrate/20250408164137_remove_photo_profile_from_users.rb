class RemovePhotoProfileFromUsers < ActiveRecord::Migration[8.0]
  def change
    remove_column :users, :photo_profile, :string
  end
end
