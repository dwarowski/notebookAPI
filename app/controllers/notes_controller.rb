# frozen_string_literal: true

class NotesController < ApplicationController
  before_action :set_note, only: %i[show update destroy]

  # GET /notes
  def index
    @notes = current_user.notes
    render json: @notes
  end

  # GET /notes/:title
  def show
    if @note
      render json: @note
    else
      render json: { error: 'Not found' }, status: :not_found
    end
  end

  # POST /notes
  def create
    @note = current_user.notes.build(note_params)

    if @note.save
      render json: @note, status: :created
    else
      render json: @note.errors, status: :unprocessable_content
    end
  end

  # PATCH/PUT /notes/:title
  def update
    if @note
      if @note.update(note_params)
        render json: @note
      else
        render json: @note.errors, status: :unprocessable_content
      end
    else
      render json: { error: 'not found' }, status: :not_found
    end
  end

  # DELETE /notes/:title
  def destroy
    if @note
      if @note.destroy!
        render status: :no_content
      else
        render json: @note.errors, status: :interntal_server_error
      end
    else
      render json: { error: 'not found' }, status: :not_found
    end
  end

  private

  # Use callbacks to share common setup or constraints between actions.
  def set_note
    @note = current_user.notes.find_by(title: params.expect(:title))
  rescue StandardError => e
    raise ActionController::BadRequest, e.message
  end

  # Only allow a list of trusted parameters through.
  def note_params
    params.expect(note: %i[title content])
  rescue StandardError => e
    raise ActionController::BadRequest, e.message
  end
end
