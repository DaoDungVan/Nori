import { getAuth } from '../../../../server/auth'

export const dynamic = 'force-dynamic'

const handle = (request: Request) => getAuth().handler(request)

export const GET = handle
export const POST = handle
