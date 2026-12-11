class Collection < ApplicationRecord
    has_many :collection_memberships, dependent: :destroy
    has_many :paintings, through: :collection_memberships
    validates :name, presence: true
end
