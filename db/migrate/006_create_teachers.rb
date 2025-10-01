class CreateTeachers < ActiveRecord::Migration[7.0]
  def change
    create_table :teachers do |t|
      t.references :user, null: false, foreign_key: true
      t.string :employee_id, null: false
      t.string :department, null: false
      t.string :phone, null: false
      t.text :address, null: false
      t.string :qualification
      t.integer :experience_years, default: 0
      t.string :specialization
      t.boolean :active, default: true
      t.timestamps null: false
    end

    add_index :teachers, :employee_id, unique: true
    add_index :teachers, :department
  end
end
