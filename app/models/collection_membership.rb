class CollectionMembership < ApplicationRecord
  belongs_to :painting
  belongs_to :collection
end
