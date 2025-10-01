class CreateSubjects < ActiveRecord::Migration[7.0]
  def change
    create_table :subjects do |t|
      t.string :name, null: false
      t.string :code, null: false
      t.text :description
      t.string :department
      t.boolean :active, default: true
      t.timestamps null: false
    end

    add_index :subjects, :name, unique: true
    add_index :subjects, :code, unique: true
    add_index :subjects, :department
  end
end
