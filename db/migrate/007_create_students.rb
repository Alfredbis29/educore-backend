class CreateStudents < ActiveRecord::Migration[7.0]
  def change
    create_table :students do |t|
      t.references :user, null: false, foreign_key: true
      t.string :student_id, null: false
      t.date :date_of_birth, null: false
      t.string :phone, null: false
      t.text :address, null: false
      t.string :grade
      t.string :parent_name
      t.string :parent_phone
      t.string :emergency_contact
      t.string :emergency_phone
      t.boolean :active, default: true
      t.timestamps null: false
    end

    add_index :students, :student_id, unique: true
    add_index :students, :grade
  end
end
