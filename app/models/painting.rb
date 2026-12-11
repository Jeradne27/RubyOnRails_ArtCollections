class Painting < ApplicationRecord
    has_many :collection_memberships, dependent: :destroy
    has_many :collections, through: :collection_memberships
    validates :title, :artist, presence: true
end
