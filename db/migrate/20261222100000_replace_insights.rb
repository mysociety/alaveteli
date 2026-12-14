class ReplaceInsights < ActiveRecord::Migration[8.0]
  def change
    drop_table :insights do |t|
      t.references :info_request, foreign_key: true
      t.string :model
      t.decimal :temperature, precision: 8, scale: 2
      t.text :prompt_template
      t.jsonb :output

      t.timestamps
    end

    create_table :insights do |t|
      t.references :info_request, foreign_key: true
      t.references :subject, polymorphic: true, null: false, index: false
      t.string :kind, null: false
      t.string :input_digest, null: false
      t.jsonb :output

      t.timestamps

      t.index [:subject_type, :subject_id, :kind], unique: true
    end
  end
end
