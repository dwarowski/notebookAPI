# frozen_string_literal: true

class ChangedBodyToConent < ActiveRecord::Migration[8.0]
  def change
    rename_column(:notes, :body, :content)
  end
end
