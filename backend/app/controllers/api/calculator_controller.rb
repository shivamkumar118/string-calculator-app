class Api::CalculatorController < ApplicationController
  def add
    begin
      result = StringCalculator.add(params[:numbers])
      render json: { result: result }, status: :ok
    rescue StringCalculator::NegativeNumberError => e
      render json: { error: e.message }, status: :bad_request
    rescue => e
      render json: { error: 'Invalid input format' }, status: :bad_request
    end
  end
end
