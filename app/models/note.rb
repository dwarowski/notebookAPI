# frozen_string_literal: true

class Note < ApplicationRecord
  belongs_to :user
  validates(:title, presence: true, uniqueness: true)
  validates(:content, length: { minimum: 5 })
end
