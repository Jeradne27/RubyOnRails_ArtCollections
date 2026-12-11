class CreateGalleryCollections < ActiveRecord::Migration[8.0]
  def change
    create_table :gallery_collections do |t|
      t.string :name, null: false
      t.timestamps
    end

    create_table :paintings do |t|
      t.string :artTitle, null:false
      t.string :artist, null: false
      t.integer :dateCreated
      t.string :lastCollection
      t.string :medium
      t.timestamps
    end

    create_table :gallery_paintings do |t|
      t.references :gallery, null: false, foreign_key: true
      t.references :painting, null: false, foreign_key: true
      t.timestamps
    end

    add_index :gallery_paintings,
      [:gallery_id, :painting_id],
      unique: true
  end
end
