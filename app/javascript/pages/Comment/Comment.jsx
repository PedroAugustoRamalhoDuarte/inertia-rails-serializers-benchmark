export default function Comment({ comment }) {
  return (
    <div>
      <p className="my-5">
        <strong className="block font-medium mb-1">Name:</strong>
        {comment.name?.toString()}
      </p>
      <p className="my-5">
        <strong className="block font-medium mb-1">Body:</strong>
        {comment.body?.toString()}
      </p>
      <p className="my-5">
        <strong className="block font-medium mb-1">Post:</strong>
        {comment.post_id?.toString()}
      </p>
    </div>
  )
}
