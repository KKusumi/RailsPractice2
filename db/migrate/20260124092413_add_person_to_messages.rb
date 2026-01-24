class AddPersonToMessages < ActiveRecord::Migration[8.1]
  def change
    add_reference :messages, :person, null: false, foreign_key: true
  end
end
