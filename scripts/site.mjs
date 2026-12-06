// The public origin share cards and canonical URLs point at.
// Set SITE_ORIGIN when building for a real domain.
export const SITE_ORIGIN = (
	process.env.SITE_ORIGIN ?? 'https://toolitykit.vercel.app'
).replace(/\/$/, '');
