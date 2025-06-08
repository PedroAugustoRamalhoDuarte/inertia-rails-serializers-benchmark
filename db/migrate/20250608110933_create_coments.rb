class CreateComents < ActiveRecord::Migration[8.0]
  def change
    create_table :coments do |t|
      t.string :name
      t.string :body
      t.references :post, null: false, foreign_key: true

      t.timestamps
    end
  end
end
