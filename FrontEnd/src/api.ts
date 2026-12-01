// Default API URL.
// In preprod, VITE_API_URL=/api (see .env.production): Caddy relays /api to the backend.
// In dev, no variable: same behavior as before (same host, port 8080).
export const API_URL: string =
  import.meta.env.VITE_API_URL ?? `${window.location.protocol}//${window.location.hostname}:8080`

