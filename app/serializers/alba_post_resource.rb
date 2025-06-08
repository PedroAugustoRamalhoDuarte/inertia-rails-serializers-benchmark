class AlbaPostResource
  include Alba::Resource
  attributes :id, :body

  many :comments, resource: AlbaCommentResource
end
