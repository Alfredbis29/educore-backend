class CreateGrades < ActiveRecord::Migration[7.0]
  def change
    create_table :grades do |t|
      t.references :student, null: false, foreign_key: true
      t.references :course, null: false, foreign_key: true
      t.references :teacher, null: false, foreign_key: true
      t.decimal :points, precision: 5, scale: 2, null: false
      t.string :letter_grade, null: false
      t.string :assignment_name
      t.text :comments
      t.timestamps null: false
    end

    add_index :grades, [:student_id, :course_id, :assignment_name], unique: true
    add_index :grades, :points
    add_index :grades, :letter_grade
    add_index :grades, :created_at
  end
end
