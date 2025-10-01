class CreateTranscripts < ActiveRecord::Migration[7.0]
  def change
    create_table :transcripts do |t|
      t.references :student, null: false, foreign_key: true
      t.references :course, null: false, foreign_key: true
      t.string :semester, null: false
      t.string :academic_year, null: false
      t.decimal :gpa, precision: 3, scale: 2, null: false
      t.integer :credits_earned, null: false, default: 0
      t.decimal :grade_points, precision: 5, scale: 2
      t.decimal :quality_points, precision: 5, scale: 2
      t.timestamps null: false
    end

    add_index :transcripts, [:student_id, :course_id, :semester, :academic_year], unique: true, name: 'index_transcripts_unique'
    add_index :transcripts, [:student_id, :semester, :academic_year]
    add_index :transcripts, :gpa
    add_index :transcripts, [:academic_year, :semester]
  end
end
