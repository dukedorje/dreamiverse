# The hits table logged every page view with its address. Views that count
# toward starlight are now remembered in the cache for a day instead.
class DropHits < ActiveRecord::Migration[7.0]
  def up
    drop_table :hits
  end

  def down
    create_table :hits do |t|
      t.integer :user_id
      t.string :ip_address, limit: 15
      t.string :url_path, limit: 255
      t.timestamps
      t.index [:url_path, :ip_address]
    end
  end
end
