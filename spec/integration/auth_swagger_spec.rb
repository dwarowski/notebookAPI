require 'swagger_helper'

RSpec.describe 'auth', type: :request do
  path '/register' do
    post('register auth') do
      tags ['Auth']
      security []
      consumes 'application/json'
      parameter name: :credentials,
                description: 'register cred',
                in: :body,
                schema: {
                  type: :object,
                  properties: {
                    username: { type: :string },
                    password: { type: :string }
                  },
                  required: %w[username password]
                }
      response(201, 'successful') do
        let(:credentials) { { username: 'user', password: 'pass' } }

        run_test! do |response|
          example = JSON.parse(response.body)
          RSpec.current_example.metadata[:response][:content] =
            { 'application/json' => { example: example } }
        end
      end

      response 422, 'unprocessable content' do
        let(:credentials) { { username: '', password: '' } }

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
      tags ['Auth']
      security []
      consumes 'application/json'
      parameter name: :credentials,
                description: 'login cred',
                in: :body,
                schema: {
                  type: :object,
                  properties: {
                    username: { type: :string },
                    password: { type: :string }
                  },
                  required: %w[username password]
                }
      before do
        create(:user, username: 'user', password: 'pass')
      end

      response(200, 'successful') do
        let(:credentials) { { username: 'user', password: 'pass' } }

        run_test! do |response|
          example = JSON.parse(response.body)
          RSpec.current_example.metadata[:response][:content] =
            { 'application/json' => { example: example } }
        end
      end

      response 401, 'unauthorized' do
        let(:credentials) { { username: 'user', password: 'wad' } }

        run_test! do |response|
          example = JSON.parse(response.body)
          RSpec.current_example.metadata[:response][:content] =
            { 'application/json' => { example: example } }
        end
      end
    end
  end
end
