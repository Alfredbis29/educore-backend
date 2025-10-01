class CreateCourses < ActiveRecord::Migration[7.0]
  def change
    create_table :courses do |t|
      t.references :teacher, null: false, foreign_key: true
      t.references :subject, null: false, foreign_key: true
      t.string :name, null: false
      t.string :code, null: false
      t.text :description
      t.integer :credits, null: false
      t.string :semester, null: false
      t.string :academic_year, null: false
      t.string :schedule
      t.string :room
      t.integer :max_students, default: 30
      t.boolean :active, default: true
      t.timestamps null: false
    end

    add_index :courses, :code, unique: true
    add_index :courses, :semester
    add_index :courses, :academic_year
    add_index :courses, [:semester, :academic_year]
  end
end
