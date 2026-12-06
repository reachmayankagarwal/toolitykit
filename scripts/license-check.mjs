// Fails if any installed npm package has a license outside ALLOWED.
// Reads package-lock.json, so run it after `npm ci`.
import { readFileSync, existsSync } from 'node:fs';

// Licenses compatible with shipping under AGPL-3.0-or-later.
const ALLOWED = new Set([
	'0BSD',
	'AGPL-3.0-or-later',
	'Apache-2.0',
	'BlueOak-1.0.0',
	'BSD-2-Clause',
	'BSD-3-Clause',
	'CC-BY-4.0',
	'CC0-1.0',
	'GPL-3.0-or-later',
	'ISC',
	'LGPL-2.1-or-later',
	'LGPL-3.0-or-later',
	'MIT',
	'MIT-0',
	'MPL-2.0',
	'Public Domain',
	'PSF-2.0',
	'Python-2.0',
	'Unlicense',
	'WTFPL',
	'Zlib',
]);

// Old packages with no SPDX "license" field; checked by hand.
const OVERRIDES = {
	'node_modules/body/node_modules/bytes': 'MIT',
	'node_modules/cli-table': 'MIT',
};

// ponytail: flat SPDX only (A OR B, A AND B, one level of parens); fine for
// every expression in the lockfile today.
function allowed(expr) {
	return expr
		.replace(/[()]/g, '')
		.split(/\s+OR\s+/)
		.some((group) =>
			group.split(/\s+AND\s+/).every((id) => ALLOWED.has(id.trim())),
		);
}

function licenseOf(path, entry) {
	if (OVERRIDES[path]) return OVERRIDES[path];
	if (typeof entry.license === 'string') return entry.license;
	const pkg = `${path}/package.json`;
	if (!existsSync(pkg)) return undefined;
	const { license, licenses } = JSON.parse(readFileSync(pkg, 'utf8'));
	if (typeof license === 'string') return license;
	if (Array.isArray(licenses))
		return licenses.map((l) => l.type ?? l).join(' OR ');
	return undefined;
}

const lock = JSON.parse(readFileSync('package-lock.json', 'utf8'));
const bad = [];
for (const [path, entry] of Object.entries(lock.packages)) {
	if (!path) continue;
	const license = licenseOf(path, entry);
	if (!license || !allowed(license))
		bad.push(`${path}: ${license ?? 'no license'}`);
}

if (bad.length) {
	console.error(`License check failed for ${bad.length} package(s):`);
	for (const line of bad) console.error(`  ${line}`);
	process.exitCode = 1;
} else {
	console.log(
		`License check passed (${Object.keys(lock.packages).length - 1} packages).`,
	);
}
