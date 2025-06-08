import { Head, Link } from '@inertiajs/react'
import Form from './Form'

export default function New({ coment }) {
  return (
    <>
      <Head title="New coment" />

      <div className="mx-auto md:w-2/3 w-full px-8 pt-8">
        <h1 className="font-bold text-4xl">New coment</h1>

        <Form
          coment={coment}
          onSubmit={(form) => {
            form.transform((data) => ({ coment: data }))
            form.post('/coments')
          }}
          submitText="Create Coment"
        />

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
