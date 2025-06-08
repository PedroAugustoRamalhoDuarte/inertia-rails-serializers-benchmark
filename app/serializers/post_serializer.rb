class PostSerializer < ActiveModel::Serializer
  attributes :id, :body
  has_many :comments, serializer: CommentSerializer
end
