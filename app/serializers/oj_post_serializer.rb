class OjPostSerializer < Oj::Serializer
  attributes :id, :body

  has_many :comments, serializer: OjCommentSerializer
end
