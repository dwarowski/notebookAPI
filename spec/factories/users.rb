FactoryBot.define do
  factory :user do
    sequence(:username) { |n| "example #{n}" }
    password_digest { 'MyString' }
  end
end
