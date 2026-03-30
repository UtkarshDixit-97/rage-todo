class CreateItems < ActiveRecord::Migration[8.1]
  def change
    create_table :items do |t|
      t.string :content, null: false
      t.boolean :is_completed, null: false, default: false
      t.references :group, index: true, null: false
      t.timestamps
    end
  end
end
