import type { NextConfig } from 'next'

const config: NextConfig = {
  transpilePackages: ['@nori/db', '@nori/shared'],
  poweredByHeader: false,
}

export default config
