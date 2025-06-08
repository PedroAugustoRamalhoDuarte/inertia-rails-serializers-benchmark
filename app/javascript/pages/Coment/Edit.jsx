import { Head, Link } from '@inertiajs/react'
import Form from './Form'

export default function Edit({ coment }) {
  return (
    <>
      <Head title="Editing coment" />

      <div className="mx-auto md:w-2/3 w-full px-8 pt-8">
        <h1 className="font-bold text-4xl">Editing coment</h1>

        <Form
          coment={coment}
          onSubmit={(form) => {
            form.transform((data) => ({ coment: data }))
            form.patch(`/coments/${coment.id}`)
          }}
          submitText="Update Coment"
        />

        <Link
          href={`/coments/${coment.id}`}
          className="ml-2 rounded-lg py-3 px-5 bg-gray-100 inline-block font-medium"
        >
          Show this coment
        </Link>
        <Link
          href="/coments"
          className="ml-2 rounded-lg py-3 px-5 bg-gray-100 inline-block font-medium"
        >
          Back to coments
        </Link>
      </div>
    </>
  )
}
