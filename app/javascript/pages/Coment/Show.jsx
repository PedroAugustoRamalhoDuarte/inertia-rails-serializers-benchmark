import { Head, Link } from '@inertiajs/react'
import Coment from './Coment'

export default function Show({ coment, flash }) {
  return (
    <>
      <Head title={`Coment #${coment.id}`} />

      <div className="mx-auto md:w-2/3 w-full px-8 pt-8">
        <div className="mx-auto">
          {flash.notice && (
            <p className="py-2 px-3 bg-green-50 mb-5 text-green-500 font-medium rounded-lg inline-block">
              {flash.notice}
            </p>
          )}

          <h1 className="font-bold text-4xl">Coment #{coment.id}</h1>

          <Coment coment={coment} />

          <Link
            href={`/coments/${coment.id}/edit`}
            className="mt-2 rounded-lg py-3 px-5 bg-gray-100 inline-block font-medium"
          >
            Edit this coment
          </Link>
          <Link
            href="/coments"
            className="ml-2 rounded-lg py-3 px-5 bg-gray-100 inline-block font-medium"
          >
            Back to coments
          </Link>
          <div className="inline-block ml-2">
            <Link
              href={`/coments/${coment.id}`}
              as="button"
              method="delete"
              className="mt-2 rounded-lg py-3 px-5 bg-gray-100 font-medium"
            >
              Destroy this coment
            </Link>
          </div>
        </div>
      </div>
    </>
  )
}
