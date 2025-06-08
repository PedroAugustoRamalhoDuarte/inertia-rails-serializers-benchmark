export default function Coment({ coment }) {
  return (
    <div>
      <p className="my-5">
        <strong className="block font-medium mb-1">Name:</strong>
        {coment.name?.toString()}
      </p>
      <p className="my-5">
        <strong className="block font-medium mb-1">Body:</strong>
        {coment.body?.toString()}
      </p>
      <p className="my-5">
        <strong className="block font-medium mb-1">Post:</strong>
        {coment.post_id?.toString()}
      </p>
    </div>
  )
}
