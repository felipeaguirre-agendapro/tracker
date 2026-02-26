class AddEnvironmentToTrackings < ActiveRecord::Migration[8.1]
  def change
    add_column :trackings, :environment, :string, default: "dev"
    add_index :trackings, :environment
  end
end
