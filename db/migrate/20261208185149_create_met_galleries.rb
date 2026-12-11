class CreateMetGalleries < ActiveRecord::Migration[8.0]
  def change
    create_table :met_galleries do |t|
      t.string :artTitle
      t.string :artist
      t.integer :dateCreated
      t.string :locationCreated
      t.string :lastCollection
      t.string :medium

      t.timestamps
    end
  end
end
