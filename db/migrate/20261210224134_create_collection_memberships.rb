class CreateCollectionMemberships < ActiveRecord::Migration[8.0]
  def change
    create_table :collection_memberships do |t|
      t.references :painting, null: false, foreign_key: true
      t.references :collection, null: false, foreign_key: true

      t.timestamps
      t.index [:collection_id, :painting_id], unique: true
    end
  end
end
