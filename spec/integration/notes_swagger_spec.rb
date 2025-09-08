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
        run_test!
      end
    end
  end

  path '/notes/{title}' do
    parameter name: 'title', in: :path, type: :string, description: 'title'

    get('show note') do
      response(200, 'successful') do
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
      response(200, 'successful') do
        run_test!
      end
    end

    put('update note') do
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
      response(200, 'successful') do
        run_test!
      end
    end

    delete('delete note') do
      response(204, 'no content') do
        run_test!
      end
    end
  end
end
