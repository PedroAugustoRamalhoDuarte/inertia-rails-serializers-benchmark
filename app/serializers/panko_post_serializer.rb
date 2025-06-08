class PankoPostSerializer < Panko::Serializer
  attributes :id, :body

  has_many :comments, serializer: PankoCommentSerializer
end
