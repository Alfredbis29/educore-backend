class CreateEnrollments < ActiveRecord::Migration[7.0]
  def change
    create_table :enrollments do |t|
      t.references :student, null: false, foreign_key: true
      t.references :course, null: false, foreign_key: true
      t.date :enrollment_date, null: false
      t.string :status, null: false, default: 'active'
      t.timestamps null: false
    end

    add_index :enrollments, [:student_id, :course_id], unique: true
    add_index :enrollments, :status
    add_index :enrollments, :enrollment_date
  end
end
