# frozen_string_literal: true

require 'rails_helper'

# rubocop:disable RSpec/ExampleLength, Lint/MissingCopEnableDirective
RSpec.describe 'Notes', type: :request do
  describe 'GET /notes' do
    it 'returns collection of notes', :aggregate_failures do
      user = create(:user)
      create_list(:note, 5, user: user)
      get notes_path, headers: { 'Authorization' => "Bearer #{user.token}" }
      json = JSON.parse(response.body)

      expect(response).to have_http_status(:ok)
      expect(json.size).to eq(5)
      expect(json).to all(include('title', 'content'))
    end

    it 'unauthorized' do
      get notes_path
      expect(response).to have_http_status(:unauthorized)
    end
  end

  describe 'GET /notes/:title' do
    it 'return one note', :aggregate_failures do
      user = create(:user)
      note = create(:note, title: 'My Note', content: 'Some text', user: user)
      get note_path(note.title), headers: { 'Authorization' => "Bearer #{user.token}" }
      json = JSON.parse(response.body)

      expect(response).to have_http_status(:ok)
      expect(json).to eq({
                           'title' => note.title,
                           'content' => note.content
                         })
    end

    it 'cant find record' do
      user = create(:user)
      get note_path('str'), headers: { 'Authorization' => "Bearer #{user.token}" }
      expect(response).to have_http_status(:not_found)
    end

    it 'unauthorized' do
      user = create(:user)
      note = create(:note, title: 'My Note', content: 'Some text', user: user)
      get note_path(note.title)
      expect(response).to have_http_status(:unauthorized)
    end
  end

  describe 'POST /notes' do
    it 'create note' do
      user = create(:user)
      post notes_path, params: { note: { title: 'title', content: 'content' } }, as: :json,
                       headers: { 'Authorization' => "Bearer #{user.token}" }
      expect(response).to have_http_status(:created)
    end

    describe 'exceptions' do
      it 'unauthorized' do
        post notes_path, params: { note: { title: 'title', content: 'content' } }, as: :json
        expect(response).to have_http_status(:unauthorized)
      end

      it 'invalid title' do
        user = create(:user)
        post notes_path, params: { note: { title: '', content: 'content' } }, as: :json,
                         headers: { 'Authorization' => "Bearer #{user.token}" }
        expect(response).to have_http_status(:unprocessable_content)
      end

      it 'invalid content' do
        user = create(:user)
        post notes_path, params: { note: { title: 'title', content: '1234' } }, as: :json,
                         headers: { 'Authorization' => "Bearer #{user.token}" }
        expect(response).to have_http_status(:unprocessable_content)
      end

      it 'not uniq title' do
        user = create(:user)
        create(:note, title: 'title')
        post notes_path, params: { note: { title: 'title', content: 'content' } }, as: :json,
                         headers: { 'Authorization' => "Bearer #{user.token}" }
        expect(response).to have_http_status(:unprocessable_content)
      end

      it 'parse error' do
        user = create(:user)
        post notes_path, params: { note: {} }, as: :json, headers: { 'Authorization' => "Bearer #{user.token}" }
        expect(response).to have_http_status(:bad_request)
      end
    end
  end

  describe 'DELETE /notes' do
    it 'delete note' do
      user = create(:user)
      note = create(:note, title: 'My Note', content: 'Some text', user: user)
      delete note_path(note.title), headers: { 'Authorization' => "Bearer #{user.token}" }
      expect(response).to have_http_status(:no_content)
    end

    it 'delete not existing record' do
      user = create(:user)
      delete note_path('title'), headers: { 'Authorization' => "Bearer #{user.token}" }
      expect(response).to have_http_status(:not_found)
    end

    it 'unauthorized' do
      user = create(:user)
      note = create(:note, title: 'My Note', content: 'Some text', user: user)
      delete note_path(note.title)
      expect(response).to have_http_status(:unauthorized)
    end
  end

  describe 'PATCH /notes/:title' do
    it 'updates title', :aggregate_failures do
      user = create(:user)
      note = create(:note, title: 'My Note', content: 'Some text', user: user)
      patch note_path(note.title), params: { note: { title: 'New title' } }, as: :json,
                                   headers: { 'Authorization' => "Bearer #{user.token}" }
      json = JSON.parse(response.body)

      expect(response).to have_http_status(:ok)
      expect(json).to eq({
                           'title' => 'New title',
                           'content' => note.content
                         })
    end

    it 'updates content', :aggregate_failures do
      user = create(:user)
      note = create(:note, title: 'My Note', content: 'Some text', user: user)
      patch note_path(note.title), params: { note: { content: 'New content' } }, as: :json,
                                   headers: { 'Authorization' => "Bearer #{user.token}" }
      json = JSON.parse(response.body)

      expect(response).to have_http_status(:ok)
      expect(json).to eq({
                           'title' => note.title,
                           'content' => 'New content'
                         })
    end

    describe 'exceptions' do
      it 'update not existing record' do
        user = create(:user)
        patch note_path('title'), headers: { 'Authorization' => "Bearer #{user.token}" }
        expect(response).to have_http_status(:not_found)
      end

      it 'invalid title' do
        user = create(:user)
        note = create(:note, title: 'My Note', content: 'Some text', user: user)
        patch note_path(note.title), params: { note: { title: '' } }, as: :json,
                                     headers: { 'Authorization' => "Bearer #{user.token}" }
        expect(response).to have_http_status(:unprocessable_content)
      end

      it 'invalid content' do
        user = create(:user)
        note = create(:note, title: 'My Note', content: 'Some text', user: user)
        patch note_path(note.title), params: { note: { content: '1234' } }, as: :json,
                                     headers: { 'Authorization' => "Bearer #{user.token}" }
        expect(response).to have_http_status(:unprocessable_content)
      end

      it 'not uniq title' do
        user = create(:user)
        note = create(:note, title: 'My Note', content: 'Some text', user: user)
        create(:note, title: 'title', content: 'Some text', user: user)
        patch note_path(note.title), params: { note: { title: 'title' } }, as: :json,
                                     headers: { 'Authorization' => "Bearer #{user.token}" }
        expect(response).to have_http_status(:unprocessable_content)
      end

      it 'parse error' do
        user = create(:user)
        note = create(:note, title: 'My Note', content: 'Some text', user: user)
        patch note_path(note.title), params: { note: {} }, as: :json,
                                     headers: { 'Authorization' => "Bearer #{user.token}" }
        expect(response).to have_http_status(:bad_request)
      end

      it 'unauthorized' do
        user = create(:user)
        note = create(:note, title: 'My Note', content: 'Some text', user: user)
        patch note_path(note.title), params: { note: { content: 'New content' } }, as: :json
        expect(response).to have_http_status(:unauthorized)
      end
    end
  end
end
