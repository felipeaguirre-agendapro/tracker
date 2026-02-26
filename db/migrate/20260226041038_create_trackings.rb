class CreateTrackings < ActiveRecord::Migration[8.1]
  def change
    create_table :trackings do |t|
      t.string :repository
      t.string :event_type
      t.jsonb :data

      t.timestamps
    end
    add_index :trackings, :repository
    add_index :trackings, :event_type
    add_index :trackings, :created_at
  end
end
