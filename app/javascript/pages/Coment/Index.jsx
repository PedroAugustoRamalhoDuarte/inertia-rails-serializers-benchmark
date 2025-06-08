import { Head, Link } from '@inertiajs/react'
import { Fragment } from 'react'
import Coment from './Coment'

export default function Index({ coments, flash }) {
  return (
    <>
      <Head title="Coments" />
      <div className="mx-auto md:w-2/3 w-full px-8 pt-8">
        {flash.notice && (
          <p className="py-2 px-3 bg-green-50 mb-5 text-green-500 font-medium rounded-lg inline-block">
            {flash.notice}
          </p>
        )}
        <div className="flex justify-between items-center">
          <h1 className="font-bold text-4xl">Coments</h1>
          <Link
            href="/coments/new"
            className="rounded-lg py-3 px-5 bg-blue-600 text-white block font-medium"
          >
            New coment
          </Link>
        </div>

        <div className="min-w-full">
          {coments.map((coment) => (
            <Fragment key={coment.id}>
              <Coment coment={coment} />
              <p>
                <Link
                  href={`/coments/${coment.id}`}
                  className="ml-2 rounded-lg py-3 px-5 bg-gray-100 inline-block font-medium"
                >
                  Show this coment
                </Link>
              </p>
            </Fragment>
          ))}
        </div>
      </div>
    </>
  )
}
