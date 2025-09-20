require 'rails_helper'

RSpec.describe 'Api::Calculator', type: :request do
  describe 'POST /api/calculator/add' do
    context 'with valid input' do
      it 'returns the sum for empty string' do
        post '/api/calculator/add', params: { numbers: '' }
        expect(response).to have_http_status(:ok)
        expect(JSON.parse(response.body)).to eq({ 'result' => 0 })
      end

      it 'returns the sum for single number' do
        post '/api/calculator/add', params: { numbers: '5' }
        expect(response).to have_http_status(:ok)
        expect(JSON.parse(response.body)).to eq({ 'result' => 5 })
      end

      it 'returns the sum for comma-separated numbers' do
        post '/api/calculator/add', params: { numbers: '1,2,3' }
        expect(response).to have_http_status(:ok)
        expect(JSON.parse(response.body)).to eq({ 'result' => 6 })
      end

      it 'returns the sum for newline-separated numbers' do
        post '/api/calculator/add', params: { numbers: "1\n2\n3" }
        expect(response).to have_http_status(:ok)
        expect(JSON.parse(response.body)).to eq({ 'result' => 6 })
      end

      it 'returns the sum for custom delimiters' do
        post '/api/calculator/add', params: { numbers: "//;\n1;2;3" }
        expect(response).to have_http_status(:ok)
        expect(JSON.parse(response.body)).to eq({ 'result' => 6 })
      end
    end

    context 'with negative numbers' do
      it 'returns error message' do
        post '/api/calculator/add', params: { numbers: '1,-2,3' }
        expect(response).to have_http_status(:bad_request)
        expect(JSON.parse(response.body)).to eq({ 'error' => 'negative numbers not allowed -2' })
      end
    end

    context 'with invalid input' do
      it 'returns error message' do
        post '/api/calculator/add', params: { numbers: '1,abc' }
        expect(response).to have_http_status(:bad_request)
        expect(JSON.parse(response.body)).to eq({ 'error' => 'Invalid input format' })
      end
    end
  end
end
