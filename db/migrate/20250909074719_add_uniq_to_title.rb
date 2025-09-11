# frozen_string_literal: true

class AddUniqToTitle < ActiveRecord::Migration[8.0]
  def change
    add_index :notes, :title, unique: true
  end
end
