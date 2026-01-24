class BoardMessage < ApplicationRecord
  belongs_to :board_user
  self.per_page = 5

  validates :content, presence: { message: "は、必須項目です。" }
end
