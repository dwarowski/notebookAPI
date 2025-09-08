# frozen_string_literal: true

class NoteSerializer < ActiveModel::Serializer
  attributes :title, :content
end
