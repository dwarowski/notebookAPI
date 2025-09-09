# frozen_string_literal: true

require 'rails_helper'

# rubocop:disable RSpec/ExampleLength, Lint/MissingCopEnableDirective
RSpec.describe 'Notes', type: :request do
  describe 'GET /notes' do
    it 'returns collection of notes', :aggregate_failures do
      create_list(:note, 5)
      get notes_path
      json = JSON.parse(response.body)

      expect(response).to have_http_status(:ok)
      expect(json.size).to eq(5)
      expect(json).to all(include('title', 'content'))
    end
  end

  describe 'GET /notes/:title' do
    it 'return one note', :aggregate_failures do
      note = create(:note, title: 'My Note', content: 'Some text')
      get note_path(note.title)
      json = JSON.parse(response.body)

      expect(response).to have_http_status(:ok)
      expect(json).to eq({
                           'title' => note.title,
                           'content' => note.content
                         })
    end

    it 'cant find record' do
      get note_path('str')
      expect(response).to have_http_status(:not_found)
    end
  end

  describe 'POST /notes' do
    it 'create note' do
      post notes_path, params: { note: { title: 'title', content: 'content' } }, as: :json
      expect(response).to have_http_status(:created)
    end

    describe 'exceptions' do
      it 'invalid title' do
        post notes_path, params: { note: { title: '', content: 'content' } }, as: :json
        expect(response).to have_http_status(:unprocessable_content)
      end

      it 'invalid content' do
        post notes_path, params: { note: { title: 'title', content: '1234' } }, as: :json
        expect(response).to have_http_status(:unprocessable_content)
      end

      it 'not uniq title' do
        create(:note, title: 'title')
        post notes_path, params: { note: { title: 'title', content: 'content' } }, as: :json
        expect(response).to have_http_status(:unprocessable_content)
      end

      it 'parse error' do
        post notes_path, params: { note: {} }, as: :json
        expect(response).to have_http_status(:bad_request)
      end
    end
  end

  describe 'DELETE /notes' do
    it 'delete note' do
      note = create(:note, title: 'My Note', content: 'Some text')
      delete note_path(note.title)
      expect(response).to have_http_status(:no_content)
    end

    it 'delete not existing record' do
      delete note_path('title')
      expect(response).to have_http_status(:not_found)
    end
  end

  describe 'PATCH /notes/:title' do
    it 'updates title', :aggregate_failures do
      note = create(:note, title: 'My Note', content: 'Some text')
      patch note_path(note.title), params: { note: { title: 'New title' } }, as: :json
      json = JSON.parse(response.body)

      expect(response).to have_http_status(:ok)
      expect(json).to eq({
                           'title' => 'New title',
                           'content' => note.content
                         })
    end

    it 'updates content', :aggregate_failures do
      note = create(:note, title: 'My Note', content: 'Some text')
      patch note_path(note.title), params: { note: { content: 'New content' } }, as: :json
      json = JSON.parse(response.body)

      expect(response).to have_http_status(:ok)
      expect(json).to eq({
                           'title' => note.title,
                           'content' => 'New content'
                         })
    end

    describe 'exceptions' do
      it 'update not existing record' do
        patch note_path('title')
        expect(response).to have_http_status(:not_found)
      end

      it 'invalid title' do
        note = create(:note, title: 'My Note', content: 'Some text')
        patch note_path(note.title), params: { note: { title: '' } }, as: :json
        expect(response).to have_http_status(:unprocessable_content)
      end

      it 'invalid content' do
        note = create(:note, title: 'My Note', content: 'Some text')
        patch note_path(note.title), params: { note: { content: '1234' } }, as: :json
        expect(response).to have_http_status(:unprocessable_content)
      end

      it 'not uniq title' do
        note = create(:note, title: 'My Note', content: 'Some text')
        create(:note, title: 'title', content: 'Some text')
        patch note_path(note.title), params: { note: { title: 'title' } }, as: :json
        expect(response).to have_http_status(:unprocessable_content)
      end

      it 'parse error' do
        note = create(:note, title: 'My Note', content: 'Some text')
        patch note_path(note.title), params: { note: {} }, as: :json
        expect(response).to have_http_status(:bad_request)
      end
    end
  end
end
