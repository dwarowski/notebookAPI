# frozen_string_literal: true

require 'rails_helper'

RSpec.describe Note, type: :model do
  it 'Valid if title is empty and content gt 5 letters' do
    user = create(:user)
    note = described_class.new(title: 'example', content: 'example', user: user)
    expect(note).to be_valid
  end

  describe 'param validations' do
    it 'not valid if title empty' do
      note = described_class.new(title: '', content: 'example')
      expect(note).not_to be_valid
    end

    it 'not valid if content lt 5 letters' do
      note = described_class.new(title: 'example', content: 'exam')
      expect(note).not_to be_valid
    end
  end
end
