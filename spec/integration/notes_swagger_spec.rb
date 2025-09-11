# frozen_string_literal: true

require 'swagger_helper'

RSpec.describe 'notes', type: :request do
  let(:user) { create(:user) }
  let(:Authorization) { "Bearer #{user.token}" }

  path '/notes' do
    parameter name: :Authorization, in: :header, type: :string, description: 'Bearer token', required: true

    get('list notes') do
      tags ['Notes']
      response 200, 'succsesful' do
        before do
          create_list(:note, 5, user: user)
        end

        run_test! do |response|
          example = JSON.parse(response.body)
          RSpec.current_example.metadata[:response][:content] =
            { 'application/json' => { example: example } }
        end
      end
    end

    post('create note') do
      tags ['Notes']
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

        run_test! do |response|
          example = JSON.parse(response.body)
          RSpec.current_example.metadata[:response][:content] =
            { 'application/json' => { example: example } }
        end
      end

      response 400, 'bad request' do
        let(:note) { {} }

        run_test! do |response|
          example = JSON.parse(response.body)
          RSpec.current_example.metadata[:response][:content] =
            { 'application/json' => { example: example } }
        end
      end

      response 422, 'unprocessable content' do
        let(:note) { { title: '', content: '1234' } }

        run_test! do |response|
          example = JSON.parse(response.body)
          RSpec.current_example.metadata[:response][:content] =
            { 'application/json' => { example: example } }
        end
      end
    end
  end

  path '/notes/{title}' do
    parameter name: :Authorization, in: :header, type: :string, description: 'Bearer token', required: true
    parameter name: 'title', in: :path, type: :string, description: 'title'

    get('show note') do
      tags ['Notes']
      response(200, 'successful') do
        before do
          create(:note, title: 'title', user: user)
        end

        let(:title) { 'title' }

        run_test! do |response|
          example = JSON.parse(response.body)
          RSpec.current_example.metadata[:response][:content] =
            { 'application/json' => { example: example } }
        end
      end

      response 404, 'not found' do
        let(:title) { 'title' }

        run_test! do |response|
          example = JSON.parse(response.body)
          RSpec.current_example.metadata[:response][:content] =
            { 'application/json' => { example: example } }
        end
      end
    end

    patch('update note') do
      tags ['Notes']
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
        create(:note, title: 'title', user: user)
      end

      response(200, 'successful') do
        let(:title) { 'title' }
        let(:note) { attributes_for(:note) }

        run_test! do |response|
          example = JSON.parse(response.body)
          RSpec.current_example.metadata[:response][:content] =
            { 'application/json' => { example: example } }
        end
      end

      response 404, 'not found' do
        let(:title) { '2' }
        let(:note) { attributes_for(:note) }

        run_test! do |response|
          example = JSON.parse(response.body)
          RSpec.current_example.metadata[:response][:content] =
            { 'application/json' => { example: example } }
        end
      end

      response 422, 'unprocessable content' do
        let(:title) { 'title' }
        let(:note) { { title: '', content: '1234' } }

        run_test! do |response|
          example = JSON.parse(response.body)
          RSpec.current_example.metadata[:response][:content] =
            { 'application/json' => { example: example } }
        end
      end

      response 400, 'bad request' do
        let(:title) { 'title' }
        let(:note) { {} }

        run_test! do |response|
          example = JSON.parse(response.body)
          RSpec.current_example.metadata[:response][:content] =
            { 'application/json' => { example: example } }
        end
      end
    end

    delete('delete note') do
      tags ['Notes']
      response(204, 'no content') do
        before do
          create(:note, title: 'title', user: user)
        end

        let(:title) { 'title' }

        run_test!
      end

      response 404, 'not found' do
        let(:title) { 'title' }

        run_test! do |response|
          example = JSON.parse(response.body)
          RSpec.current_example.metadata[:response][:content] =
            { 'application/json' => { example: example } }
        end
      end
    end
  end
end
