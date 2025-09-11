# frozen_string_literal: true

FactoryBot.define do
  factory :note do
    sequence(:title) { |n| "example #{n}" }
    content { 'example' }
    association :user
  end
end
