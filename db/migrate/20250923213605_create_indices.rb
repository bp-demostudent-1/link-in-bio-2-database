class CreateIndices < ActiveRecord::Migration[8.0]
  def change
    create_table :indices do |t|
      t.string :link_url
      t.string :link_description
      t.string :thumbnail_url

      t.timestamps
    end
  end
end
