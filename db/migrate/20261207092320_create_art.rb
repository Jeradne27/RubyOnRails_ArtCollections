class CreateArt < ActiveRecord::Migration[8.0]
  def change
    create_table :arts do |t|
      t.timestamps
    end
  end
end
