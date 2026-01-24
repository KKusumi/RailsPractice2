# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
Post.create(title: "テスト1_title", content: "テスト1_content")
Post.create(title: "テスト2_title", content: "テスト2_content")
Post.create(title: "テスト3_title", content: "テスト3_content")

Person.create(name: "テスト1_name", mail: "test@examle.com", age: 20)
Person.create(name: "テスト2_name", mail: "test@examle.com", age: 30)

Message.create(message: "テスト1", person_id: 1)
Message.create(message: "テスト2", person_id: 1)
Message.create(message: "テスト3", person_id: 1)
Message.create(message: "テスト4", person_id: 1)
Message.create(message: "テスト5", person_id: 1)
Message.create(message: "テスト6", person_id: 1)
Message.create(message: "テスト7", person_id: 1)
Message.create(message: "テスト8", person_id: 1)
Message.create(message: "テスト9", person_id: 1)
Message.create(message: "テスト10", person_id: 2)
Message.create(message: "テスト11", person_id: 2)
Message.create(message: "テスト12", person_id: 2)
Message.create(message: "テスト13", person_id: 2)
Message.create(message: "テスト14", person_id: 2)
Message.create(message: "テスト15", person_id: 2)
Message.create(message: "テスト16", person_id: 2)
Message.create(message: "テスト17", person_id: 2)
Message.create(message: "テスト18", person_id: 2)
Message.create(message: "テスト19", person_id: 2)
Message.create(message: "テスト20", person_id: 2)
