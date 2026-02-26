class AddHttpFieldsToTrackings < ActiveRecord::Migration[8.1]
  def change
    add_column :trackings, :http_method, :string
    add_column :trackings, :http_host, :string
    add_column :trackings, :http_path, :string
  end
end
