require 'rails_helper'

RSpec.describe 'Auths', type: :request do
  describe 'POST /regeister' do
    it 'create user' do
      post register_path, params: { username: 'string', password: 'string' }, as: :json
      expect(response).to have_http_status(:created)
    end

    describe 'exceptions' do
      it 'invalid username' do
        post register_path, params: { username: '', password: 'string' }, as: :json
        expect(response).to have_http_status(:unprocessable_content)
      end

      it 'invalid password' do
        post register_path, params: { username: 'string', password: '' }, as: :json
        expect(response).to have_http_status(:unprocessable_content)
      end

      it 'not uniq username' do
        create(:user, username: 'string')
        post register_path, params: { username: 'string', password: 'string' }, as: :json
        expect(response).to have_http_status(:unprocessable_content)
      end
    end
  end

  describe 'POST /login' do
    it 'log in user' do
      create(:user, username: 'string', password: 'string')
      post login_path, params: { username: 'string', password: 'string' }, as: :json

      json = JSON.parse(response.body)
      expect(response).to have_http_status(:ok)
      expect(json).to have_key('token')
      expect(json['token']).to be_a(String)
      expect(json['token'].length).to be > 0
    end

    describe 'exceptions' do
      it 'invalid username' do
        post login_path, params: { username: '', password: 'string' }, as: :json
        expect(response).to have_http_status(:unauthorized)
      end

      it 'invalid password' do
        post login_path, params: { username: 'string', password: '' }, as: :json
        expect(response).to have_http_status(:unauthorized)
      end
    end
  end
end
