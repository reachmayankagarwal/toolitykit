import { COMMIT_SHA } from 'delphitools-v2/lib/build-flags';

// AGPL-3.0 section 13: every hosted copy links to the source it runs
export const SOURCE_REPO = 'https://github.com/reachmayankagarwal/toolitykit';

export const SOURCE_URL =
	COMMIT_SHA && COMMIT_SHA !== 'dev'
		? `${SOURCE_REPO}/tree/${COMMIT_SHA}`
		: SOURCE_REPO;

export const MUPDF_URL = 'https://mupdf.com/';
