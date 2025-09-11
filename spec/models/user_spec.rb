require 'rails_helper'

RSpec.describe User, type: :model do
  it 'valid if username and password uniq' do
    user = described_class.new(username: 'testuser', password: 'password123')
    expect(user).to be_valid
  end

  it 'generates a token on creation' do
    user = described_class.create!(username: 'user2', password: 'password123', password_confirmation: 'password123')
    expect(user.token).to be_present
  end

  describe 'validations' do
    it 'is not valid without a username' do
      user = described_class.new(username: '', password: 'password123', password_confirmation: 'password123')
      expect(user).not_to be_valid
    end

    it 'is not valid without a password' do
      user = described_class.new(username: 'user1', password: '', password_confirmation: '')
      expect(user).not_to be_valid
    end

    it 'is not valid if username is not unique' do
      described_class.create!(username: 'user1', password: 'password123', password_confirmation: 'password123')
      user = described_class.new(username: 'user1', password: 'password456', password_confirmation: 'password456')
      expect(user).not_to be_valid
    end
  end
end
