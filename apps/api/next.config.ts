import { existsSync } from 'node:fs'
import type { NextConfig } from 'next'

// The one .env file is at the repository root.
if (existsSync('../../.env')) process.loadEnvFile('../../.env')

const config: NextConfig = {
  transpilePackages: ['@nori/db', '@nori/shared'],
  poweredByHeader: false,
}

export default config
