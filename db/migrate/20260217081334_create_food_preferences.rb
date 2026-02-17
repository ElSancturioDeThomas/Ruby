class CreateFoodPreferences < ActiveRecord::Migration[8.1]
  def change
    create_table :food_preferences do |t|
      t.references :user, null: false, foreign_key: true
      t.string :category
      t.string :value
      t.text :notes

      t.timestamps
    end
  end
end
