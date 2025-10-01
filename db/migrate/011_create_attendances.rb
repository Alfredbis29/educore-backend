class CreateAttendances < ActiveRecord::Migration[7.0]
  def change
    create_table :attendances do |t|
      t.references :student, null: false, foreign_key: true
      t.references :course, null: false, foreign_key: true
      t.references :teacher, null: false, foreign_key: true
      t.date :date, null: false
      t.boolean :present, null: false, default: true
      t.text :notes
      t.timestamps null: false
    end

    add_index :attendances, [:student_id, :course_id, :date], unique: true
    add_index :attendances, :date
    add_index :attendances, :present
    add_index :attendances, [:course_id, :date]
    add_index :attendances, [:student_id, :date]
  end
end
