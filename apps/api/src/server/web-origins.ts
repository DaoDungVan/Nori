/**
 * Web addresses that may call the API from a browser, from `WEB_ORIGINS`
 * (comma separated). Empty means none; the phone app does not need this.
 */
export const webOrigins = () =>
  (process.env.WEB_ORIGINS ?? '')
    .split(',')
    .map((origin) => origin.trim())
    .filter(Boolean)
