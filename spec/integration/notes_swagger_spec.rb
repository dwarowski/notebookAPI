# frozen_string_literal: true

require 'swagger_helper'

RSpec.describe 'notes', type: :request do
  path '/notes' do
    get('list notes') do
      response 200, 'succsesful' do
        run_test!
      end
    end

    post('create note') do
      consumes 'application/json'
      parameter name: :note,
                description: 'creates note',
                in: :body,
                schema: {
                  type: :object,
                  properties: {
                    title: { type: :string },
                    content: { type: :string }
                  },
                  required: %w[title content]
                }

      response(201, 'created') do
        let(:note) { attributes_for(:note) }

        run_test!
      end
    end
  end

  path '/notes/{title}' do
    parameter name: 'title', in: :path, type: :string, description: 'title'

    get('show note') do
      before do
        create(:note, title: 'title')
      end

      response(200, 'successful') do
        let(:title) { 'title' }

        run_test!
      end
    end

    patch('update note') do
      consumes 'application/json'
      parameter name: :note,
                description: 'creates note',
                in: :body,
                schema: {
                  type: :object,
                  properties: {
                    title: { type: :string },
                    content: { type: :string }
                  }
                }
      before do
        create(:note, title: 'title')
      end

      response(200, 'successful') do
        let(:title) { 'title' }
        let(:note) { attributes_for(:note) }

        run_test!
      end
    end

    delete('delete note') do
      before do
        create(:note, title: 'title')
      end

      response(204, 'no content') do
        let(:title) { 'title' }

        run_test!
      end
    end
  end
end
