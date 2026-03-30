class GroupResource < ApplicationResource
  attributes :id, :name
  has_many :items
end
