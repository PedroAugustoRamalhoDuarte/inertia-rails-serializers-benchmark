# Create a seeds with 20 posts and 10 comments for each post
20.times do |i|
  post = Post.create(body: "Post #{i}")
  10.times do |j|
    Comment.create(name: "Coment #{j}", body: "Coment #{j}", post: post)
  end
end
