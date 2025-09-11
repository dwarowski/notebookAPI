require 'swagger_helper'

RSpec.describe 'auth', type: :request do
  path '/register' do
    post('register auth') do
      consumes 'application/json'
      parameter name: :note,
                description: 'register cred',
                in: :body,
                schema: {
                  type: :object,
                  properties: {
                    username: { type: :string },
                    password: { type: :string }
                  },
                  required: %w[title content]
                }
      response(200, 'successful') do
        run_test! do |response|
          example = JSON.parse(response.body)
          RSpec.current_example.metadata[:response][:content] =
            { 'application/json' => { example: example } }
        end
      end
    end
  end

  path '/login' do
    post('login auth') do
      consumes 'application/json'
      parameter name: :note,
                description: 'login cred',
                in: :body,
                schema: {
                  type: :object,
                  properties: {
                    username: { type: :string },
                    password: { type: :string }
                  },
                  required: %w[title content]
                }

      response(200, 'successful') do
        run_test! do |response|
          example = JSON.parse(response.body)
          RSpec.current_example.metadata[:response][:content] =
            { 'application/json' => { example: example } }
        end
      end
    end
  end
end
