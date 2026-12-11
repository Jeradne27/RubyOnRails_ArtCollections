class CreatePaintings < ActiveRecord::Migration[8.0]
  def change
    create_table :paintings do |t|
      t.string :title
      t.string :artist
      t.integer :year_created
      t.string :location_created
      t.string :medium
      t.string :last_known_collection

      t.timestamps
    end
  end
end
