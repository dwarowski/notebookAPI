FactoryBot.define do
  factory :user do
    username { 'MyString' }
    password_digest { 'MyString' }
    token { 'MyString' }
  end
end
